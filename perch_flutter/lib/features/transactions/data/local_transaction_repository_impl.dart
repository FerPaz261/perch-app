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
import '../domain/transaction_repository.dart';

/// Local SQLite implementation of [TransactionRepository], computing totals
/// via `perch_logic`. Every write journals into the sync outbox in the same
/// transaction.
class LocalTransactionRepositoryImpl implements TransactionRepository {
  const LocalTransactionRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<MonthActivity> listMonth(
    int year,
    int month, {
    UuidValue? accountId,
    UuidValue? categoryId,
    TransactionType? type,
    String? search,
  }) async {
    try {
      if (month < 1 || month > 12) {
        throw PerchException(
          message: 'Month must be between 1 and 12.',
          code: logic.PerchErrorCode.invalidMonth.name,
        );
      }
      final start = DateTime.utc(year, month);
      final end = DateTime.utc(year, month + 1);

      final transactions = await MoneyTransaction.db.find(
        _store.session,
        where: (t) {
          var expr =
              t.deletedAt.equals(null) & (t.date >= start) & (t.date < end);
          if (accountId != null) {
            expr =
                expr &
                (t.accountId.equals(accountId) |
                    t.counterAccountId.equals(accountId));
          }
          if (categoryId != null) expr = expr & t.categoryId.equals(categoryId);
          if (type != null) expr = expr & t.type.equals(type);
          final query = search?.trim();
          if (query != null && query.isNotEmpty) {
            expr = expr & t.note.ilike('%$query%');
          }
          return expr;
        },
        orderByList: (t) => [t.date.desc(), t.createdAt.desc()],
      );

      final converter = await _store.converter();
      final totals = _store.guard(
        () => logic.monthTotals(transactions.asTxEntries, converter),
      );

      return MonthActivity(
        year: year,
        month: month,
        incomeBaseMinor: totals.incomeBaseMinor,
        expenseBaseMinor: totals.expenseBaseMinor,
        transactions: transactions,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<MoneyTransaction> createTransaction({
    required UuidValue accountId,
    required TransactionType type,
    required int amountMinor,
    required DateTime date,
    UuidValue? categoryId,
    UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
    UuidValue? projectId,
  }) async {
    try {
      final validated = await _validate(
        accountId: accountId,
        type: type,
        amountMinor: amountMinor,
        categoryId: categoryId,
        counterAccountId: counterAccountId,
        counterAmountMinor: counterAmountMinor,
        projectId: projectId,
      );
      return await _store.session.db.transaction((transaction) async {
        final inserted = await MoneyTransaction.db.insertRow(
          _store.session,
          MoneyTransaction(
            accountId: accountId,
            type: type,
            amountMinor: amountMinor,
            currency: validated.account.currency,
            categoryId: categoryId,
            counterAccountId: counterAccountId,
            counterAmountMinor: validated.counterAmountMinor,
            date: date,
            note: _cleanNote(note),
            projectId: projectId,
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          MoneyTransaction.t.tableName,
          inserted.id!,
        );
        return inserted;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<MoneyTransaction> updateTransaction({
    required UuidValue id,
    required UuidValue accountId,
    required TransactionType type,
    required int amountMinor,
    required DateTime date,
    UuidValue? categoryId,
    UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
    UuidValue? projectId,
  }) async {
    try {
      final existing = await _ownedTransaction(id);
      final validated = await _validate(
        accountId: accountId,
        type: type,
        amountMinor: amountMinor,
        categoryId: categoryId,
        counterAccountId: counterAccountId,
        counterAmountMinor: counterAmountMinor,
        projectId: projectId,
      );
      return await _store.session.db.transaction((transaction) async {
        final updated = await MoneyTransaction.db.updateRow(
          _store.session,
          existing.copyWith(
            accountId: accountId,
            type: type,
            amountMinor: amountMinor,
            currency: validated.account.currency,
            categoryId: categoryId,
            counterAccountId: counterAccountId,
            counterAmountMinor: validated.counterAmountMinor,
            date: date,
            note: _cleanNote(note),
            projectId: projectId,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          MoneyTransaction.t.tableName,
          updated.id!,
        );
        return updated;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<void> deleteTransaction(UuidValue id) async {
    try {
      final existing = await _ownedTransaction(id);
      final now = DateTime.now().toUtc();
      await _store.session.db.transaction((transaction) async {
        await MoneyTransaction.db.updateRow(
          _store.session,
          existing.copyWith(deletedAt: now, updatedAt: now),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          MoneyTransaction.t.tableName,
          existing.id!,
        );
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<List<UuidValue>> recentCategoryIds({int limit = 8}) async {
    try {
      final recent = await MoneyTransaction.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
        orderBy: (t) => t.date.desc(),
        limit: 100,
      );
      final seen = <UuidValue>{};
      for (final tx in recent) {
        final categoryId = tx.categoryId;
        if (categoryId != null) seen.add(categoryId);
        if (seen.length >= limit) break;
      }
      return seen.toList();
    } catch (e) {
      throw failureFrom(e);
    }
  }

  ({Account account, int? counterAmountMinor}) _asValidated(
    Account account,
    int? counterAmountMinor,
  ) => (account: account, counterAmountMinor: counterAmountMinor);

  Future<({Account account, int? counterAmountMinor})> _validate({
    required UuidValue accountId,
    required TransactionType type,
    required int amountMinor,
    required UuidValue? categoryId,
    required UuidValue? counterAccountId,
    required int? counterAmountMinor,
    required UuidValue? projectId,
  }) async {
    if (amountMinor <= 0) {
      throw PerchException(
        message: 'Amount must be greater than zero.',
        code: logic.PerchErrorCode.amountMustBePositive.name,
      );
    }
    final account = await _liveAccount(accountId);

    if (type == TransactionType.transfer) {
      if (categoryId != null) {
        throw PerchException(
          message: 'Transfers do not take a category.',
          code: logic.PerchErrorCode.transferNoCategory.name,
        );
      }
      if (counterAccountId == null) {
        throw PerchException(
          message: 'Pick the account to transfer into.',
          code: logic.PerchErrorCode.transferDestinationRequired.name,
        );
      }
      if (counterAccountId == accountId) {
        throw PerchException(
          message: 'A transfer needs two different accounts.',
          code: logic.PerchErrorCode.transferSameAccount.name,
        );
      }
      final counter = await _liveAccount(counterAccountId);
      if (counter.currency == account.currency) {
        // Same currency: the credited amount is amountMinor.
        return _asValidated(account, null);
      }
      if (counterAmountMinor == null || counterAmountMinor <= 0) {
        throw PerchException(
          message:
              'This transfer crosses currencies (${account.currency} -> '
              '${counter.currency}); enter the amount received in '
              '${counter.currency}.',
          code: logic.PerchErrorCode.crossCurrencyAmountRequired.name,
          args: [account.currency, counter.currency],
        );
      }
      return _asValidated(account, counterAmountMinor);
    }

    // Income / expense.
    if (counterAccountId != null || counterAmountMinor != null) {
      throw PerchException(
        message: 'Only transfers use a destination account.',
        code: logic.PerchErrorCode.destinationOnlyForTransfers.name,
      );
    }
    if (categoryId != null) {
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
      final expectedKind = type == TransactionType.income
          ? CategoryKind.income
          : CategoryKind.expense;
      if (category.kind != expectedKind) {
        throw PerchException(
          message:
              '"${category.name}" is not a ${expectedKind.name} '
              'category.',
          code: expectedKind == CategoryKind.income
              ? logic.PerchErrorCode.categoryNotIncome.name
              : logic.PerchErrorCode.categoryNotExpense.name,
          args: [category.name],
        );
      }
    }
    if (projectId != null) {
      final project = await Project.db.findFirstRow(
        _store.session,
        where: (t) => t.id.equals(projectId) & t.deletedAt.equals(null),
      );
      if (project == null) {
        throw PerchException(
          message: 'Project not found.',
          code: logic.PerchErrorCode.projectNotFound.name,
        );
      }
    }
    return _asValidated(account, null);
  }

  Future<Account> _liveAccount(UuidValue id) async {
    final account = await Account.db.findFirstRow(
      _store.session,
      where: (t) => t.id.equals(id) & t.deletedAt.equals(null),
    );
    if (account == null) {
      throw PerchException(
        message: 'Account not found.',
        code: logic.PerchErrorCode.accountNotFound.name,
      );
    }
    return account;
  }

  Future<MoneyTransaction> _ownedTransaction(UuidValue id) async {
    final transaction = await MoneyTransaction.db.findFirstRow(
      _store.session,
      where: (t) => t.id.equals(id) & t.deletedAt.equals(null),
    );
    if (transaction == null) {
      throw PerchException(
        message: 'Entry not found.',
        code: logic.PerchErrorCode.entryNotFound.name,
      );
    }
    return transaction;
  }

  String? _cleanNote(String? note) {
    final trimmed = note?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
