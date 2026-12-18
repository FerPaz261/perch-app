import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;
import 'package:serverpod_database/serverpod_database.dart'
    show ColumnOrderingOperations;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_store.dart';
import '../domain/budget_repository.dart';

/// Local SQLite implementation of [BudgetRepository], computing spending via
/// `perch_logic`. Every write journals into the sync outbox in the same
/// transaction.
class LocalBudgetRepositoryImpl implements BudgetRepository {
  const LocalBudgetRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<List<BudgetStatus>> statusForMonth(int year, int month) async {
    try {
      if (month < 1 || month > 12) {
        throw PerchException(
          message: 'Month must be between 1 and 12.',
          code: logic.PerchErrorCode.invalidMonth.name,
        );
      }

      final budgets = await Budget.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
      );
      final budgetByCategory = {for (final b in budgets) b.categoryId: b};

      final categories = await Category.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) & t.kind.equals(CategoryKind.expense),
        orderByList: (t) => [t.sortOrder.asc(), t.createdAt.asc()],
      );

      final start = DateTime.utc(year, month);
      final end = DateTime.utc(year, month + 1);
      final expenses = await MoneyTransaction.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) &
            t.type.equals(TransactionType.expense) &
            (t.date >= start) &
            (t.date < end),
      );
      final converter = await _store.converter();
      final spentByCategory = _store.guard(
        () =>
            logic.monthTotals(expenses.asTxEntries, converter).spentByCategory,
      );

      // Archived categories only stay visible while they have a budget or
      // spending this month; fresh suggestions come from live ones.
      final statuses = <BudgetStatus>[
        for (final category in categories)
          if (!category.archived ||
              budgetByCategory.containsKey(category.id) ||
              (spentByCategory[category.id] ?? 0) != 0)
            BudgetStatus(
              category: category,
              budgetMinor: budgetByCategory[category.id]?.amountMinor,
              spentMinor: spentByCategory[category.id] ?? 0,
            ),
      ];
      logic.sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budgetMinor,
        spentOf: (s) => s.spentMinor,
      );
      return statuses;
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<Budget> upsertBudget({
    required UuidValue categoryId,
    required int amountMinor,
  }) async {
    try {
      if (amountMinor <= 0) {
        throw PerchException(
          message: 'A budget needs an amount above zero.',
          code: logic.PerchErrorCode.budgetAmountMustBePositive.name,
        );
      }
      final category = await Category.db.findFirstRow(
        _store.session,
        where: (t) => t.id.equals(categoryId) & t.deletedAt.equals(null),
      );
      if (category == null) {
        throw PerchException(
          message: 'Category not found.',
          code: logic.PerchErrorCode.categoryNotFound.name,
        );
      }
      if (category.kind != CategoryKind.expense) {
        throw PerchException(
          message: 'Budgets apply to expense categories only.',
          code: logic.PerchErrorCode.budgetExpenseCategoriesOnly.name,
        );
      }
      final existing = await Budget.db.findFirstRow(
        _store.session,
        where: (t) =>
            t.categoryId.equals(categoryId) & t.deletedAt.equals(null),
      );
      return await _store.session.db.transaction((transaction) async {
        final saved = existing != null
            ? await Budget.db.updateRow(
                _store.session,
                existing.copyWith(
                  amountMinor: amountMinor,
                  updatedAt: DateTime.now().toUtc(),
                ),
                transaction: transaction,
              )
            : await Budget.db.insertRow(
                _store.session,
                Budget(
                  categoryId: categoryId,
                  amountMinor: amountMinor,
                ),
                transaction: transaction,
              );
        await _store.journal(transaction, Budget.t.tableName, saved.id!);
        return saved;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<void> deleteBudget(UuidValue categoryId) async {
    try {
      final existing = await Budget.db.find(
        _store.session,
        where: (t) =>
            t.categoryId.equals(categoryId) & t.deletedAt.equals(null),
      );
      if (existing.isEmpty) return;
      final now = DateTime.now().toUtc();
      await _store.session.db.transaction((transaction) async {
        await Budget.db.update(
          _store.session,
          [
            for (final b in existing)
              b.copyWith(deletedAt: now, updatedAt: now),
          ],
          transaction: transaction,
        );
        for (final b in existing) {
          await _store.journal(transaction, Budget.t.tableName, b.id!);
        }
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }
}
