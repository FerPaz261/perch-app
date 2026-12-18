import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;
import 'package:serverpod_database/serverpod_database.dart'
    show ColumnOrderingOperations, Transaction;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_store.dart';
import '../domain/category_repository.dart';

/// Local SQLite implementation of [CategoryRepository], sharing validation
/// rules from `perch_logic`. Every write runs in a single transaction and
/// journals each modified row into the sync outbox.
class LocalCategoryRepositoryImpl implements CategoryRepository {
  const LocalCategoryRepositoryImpl(this._store);

  final LocalStore _store;

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<List<Category>> list({required bool includeArchived}) => _guard(
    () => Category.db.find(
      _store.session,
      where: (t) {
        var expr = t.deletedAt.equals(null);
        if (!includeArchived) expr = expr & t.archived.equals(false);
        return expr;
      },
      orderByList: (t) => [t.sortOrder.asc(), t.createdAt.asc()],
    ),
  );

  @override
  Future<Category> createCategory({
    required String name,
    required String iconId,
    required CategoryKind kind,
  }) => _guard(() async {
    final trimmed = _validName(name);
    await _ensureUniqueName(trimmed, kind);
    final last = await Category.db.findFirstRow(
      _store.session,
      where: (t) => t.deletedAt.equals(null),
      orderBy: (t) => t.sortOrder.desc(),
    );
    return _store.session.db.transaction((transaction) async {
      final inserted = await Category.db.insertRow(
        _store.session,
        Category(
          name: trimmed,
          iconId: iconId,
          kind: kind,
          sortOrder: (last?.sortOrder ?? -1) + 1,
          archived: false,
        ),
        transaction: transaction,
      );
      await _store.journal(transaction, Category.t.tableName, inserted.id!);
      return inserted;
    });
  });

  @override
  Future<Category> updateCategory({
    required UuidValue id,
    required String name,
    required String iconId,
    required bool archived,
  }) => _guard(() async {
    final category = await _ownedCategory(id);
    final trimmed = _validName(name);
    await _ensureUniqueName(trimmed, category.kind, exceptId: id);
    final now = DateTime.now().toUtc();
    return _store.session.db.transaction((transaction) async {
      if (archived && !category.archived) {
        await _endBudget(id, now, transaction);
      }
      final updated = await Category.db.updateRow(
        _store.session,
        category.copyWith(
          name: trimmed,
          iconId: iconId,
          archived: archived,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await _store.journal(transaction, Category.t.tableName, id);
      return updated;
    });
  });

  @override
  Future<void> reorder(List<UuidValue> orderedIds) => _guard(() async {
    final categories = await list(includeArchived: true);
    final byId = {for (final c in categories) c.id!: c};
    final now = DateTime.now().toUtc();
    final updated = <Category>[];
    for (final (i, id) in orderedIds.indexed) {
      final category = byId[id];
      if (category == null) {
        throw PerchException(
          message: logic.CategoryMessages.notFound,
          code: logic.PerchErrorCode.categoryNotFound.name,
        );
      }
      if (category.sortOrder != i) {
        updated.add(category.copyWith(sortOrder: i, updatedAt: now));
      }
    }
    if (updated.isEmpty) return;
    await _store.session.db.transaction((transaction) async {
      await Category.db.update(
        _store.session,
        updated,
        transaction: transaction,
      );
      for (final c in updated) {
        await _store.journal(transaction, Category.t.tableName, c.id!);
      }
    });
  });

  @override
  Future<CategoryUsage> usage(UuidValue id) => _guard(() async {
    await _ownedCategory(id);
    return _usage(id);
  });

  @override
  Future<void> deleteCategory(UuidValue id) => _guard(() async {
    final category = await _ownedCategory(id);
    final usage = await _usage(id);
    if (usage.entryCount > 0 || usage.ruleCount > 0) {
      throw PerchException(
        message: logic.CategoryMessages.inUse,
        code: logic.PerchErrorCode.categoryInUse.name,
      );
    }
    final now = DateTime.now().toUtc();
    await _store.session.db.transaction((transaction) async {
      await _endBudget(id, now, transaction);
      await Category.db.updateRow(
        _store.session,
        category.copyWith(deletedAt: now, updatedAt: now),
        transaction: transaction,
      );
      await _store.journal(transaction, Category.t.tableName, id);
    });
  });

  @override
  Future<Category> mergeCategory({
    required UuidValue sourceId,
    required UuidValue targetId,
  }) => _guard(() async {
    if (sourceId == targetId) {
      throw PerchException(
        message: logic.CategoryMessages.mergeIntoSelf,
        code: logic.PerchErrorCode.categoryMergeIntoSelf.name,
      );
    }
    final source = await _ownedCategory(sourceId);
    final target = await _ownedCategory(targetId);
    if (source.kind != target.kind) {
      throw PerchException(
        message: logic.CategoryMessages.mergeAcrossKinds,
        code: logic.PerchErrorCode.categoryMergeAcrossKinds.name,
      );
    }
    final now = DateTime.now().toUtc();
    await _store.session.db.transaction((transaction) async {
      final entries = await MoneyTransaction.db.find(
        _store.session,
        where: (t) => t.categoryId.equals(sourceId) & t.deletedAt.equals(null),
        transaction: transaction,
      );
      if (entries.isNotEmpty) {
        await MoneyTransaction.db.update(
          _store.session,
          [
            for (final e in entries)
              e.copyWith(categoryId: targetId, updatedAt: now),
          ],
          transaction: transaction,
        );
        for (final e in entries) {
          await _store.journal(
            transaction,
            MoneyTransaction.t.tableName,
            e.id!,
          );
        }
      }
      final rules = await RecurringRule.db.find(
        _store.session,
        where: (t) => t.categoryId.equals(sourceId) & t.deletedAt.equals(null),
        transaction: transaction,
      );
      if (rules.isNotEmpty) {
        await RecurringRule.db.update(
          _store.session,
          [
            for (final r in rules)
              r.copyWith(categoryId: targetId, updatedAt: now),
          ],
          transaction: transaction,
        );
        for (final r in rules) {
          await _store.journal(transaction, RecurringRule.t.tableName, r.id!);
        }
      }
      final sourceBudget = await _liveBudget(sourceId, transaction);
      if (sourceBudget != null) {
        final targetBudget = await _liveBudget(targetId, transaction);
        await Budget.db.updateRow(
          _store.session,
          targetBudget == null
              ? sourceBudget.copyWith(categoryId: targetId, updatedAt: now)
              : sourceBudget.copyWith(deletedAt: now, updatedAt: now),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          Budget.t.tableName,
          sourceBudget.id!,
        );
      }
      await Category.db.updateRow(
        _store.session,
        source.copyWith(deletedAt: now, updatedAt: now),
        transaction: transaction,
      );
      await _store.journal(transaction, Category.t.tableName, sourceId);
    });
    return target;
  });

  String _validName(String name) {
    final trimmed = logic.cleanCategoryName(name);
    if (trimmed == null) {
      throw PerchException(
        message: logic.CategoryMessages.nameRequired,
        code: logic.PerchErrorCode.categoryNameRequired.name,
      );
    }
    return trimmed;
  }

  Future<void> _ensureUniqueName(
    String name,
    CategoryKind kind, {
    UuidValue? exceptId,
  }) async {
    final siblings = await Category.db.find(
      _store.session,
      where: (t) => t.deletedAt.equals(null) & t.kind.equals(kind),
    );
    final names = [
      for (final c in siblings)
        if (c.id != exceptId) c.name,
    ];
    if (logic.isDuplicateCategoryName(name, names)) {
      throw PerchException(
        message: logic.CategoryMessages.duplicate(name),
        code: logic.PerchErrorCode.categoryDuplicate.name,
        args: [name],
      );
    }
  }

  Future<CategoryUsage> _usage(UuidValue id) async {
    final entryCount = await MoneyTransaction.db.count(
      _store.session,
      where: (t) => t.categoryId.equals(id) & t.deletedAt.equals(null),
    );
    final ruleCount = await RecurringRule.db.count(
      _store.session,
      where: (t) => t.categoryId.equals(id) & t.deletedAt.equals(null),
    );
    final budget = await _liveBudget(id, null);
    return CategoryUsage(
      entryCount: entryCount,
      ruleCount: ruleCount,
      hasBudget: budget != null,
    );
  }

  Future<Budget?> _liveBudget(UuidValue categoryId, Transaction? transaction) {
    return Budget.db.findFirstRow(
      _store.session,
      where: (t) => t.categoryId.equals(categoryId) & t.deletedAt.equals(null),
      transaction: transaction,
    );
  }

  Future<void> _endBudget(
    UuidValue categoryId,
    DateTime now,
    Transaction transaction,
  ) async {
    final budget = await _liveBudget(categoryId, transaction);
    if (budget == null) return;
    await Budget.db.updateRow(
      _store.session,
      budget.copyWith(deletedAt: now, updatedAt: now),
      transaction: transaction,
    );
    await _store.journal(transaction, Budget.t.tableName, budget.id!);
  }

  Future<Category> _ownedCategory(UuidValue id) async {
    final category = await Category.db.findFirstRow(
      _store.session,
      where: (t) => t.id.equals(id) & t.deletedAt.equals(null),
    );
    if (category == null) {
      throw PerchException(
        message: logic.CategoryMessages.notFound,
        code: logic.PerchErrorCode.categoryNotFound.name,
      );
    }
    return category;
  }
}
