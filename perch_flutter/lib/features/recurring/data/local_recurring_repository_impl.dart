import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_store.dart';
import '../domain/recurring_repository.dart';
import 'local_recurrence.dart';

/// Local SQLite implementation of [RecurringRepository]. Every write journals
/// into the sync outbox inside the same transaction.
class LocalRecurringRepositoryImpl implements RecurringRepository {
  const LocalRecurringRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<List<RecurringRule>> list() async {
    try {
      return await RecurringRule.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
        orderBy: (t) => t.nextDueDate,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<List<RecurringRule>> due() async {
    try {
      return await RecurringRule.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) &
            t.active.equals(true) &
            t.autoPost.equals(false) &
            (t.nextDueDate <= DateTime.now().toUtc()),
        orderBy: (t) => t.nextDueDate,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<RecurringRule> createRule({
    required UuidValue accountId,
    UuidValue? categoryId,
    required TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
  }) async {
    try {
      final normalizedForeignCurrency = foreignCurrency == null
          ? null
          : _validCurrency(foreignCurrency);
      await _validate(
        accountId: accountId,
        categoryId: categoryId,
        type: type,
        amountMinor: amountMinor,
        foreignAmountMinor: foreignAmountMinor,
        foreignCurrency: normalizedForeignCurrency,
        description: description,
        autoPost: autoPost,
      );
      return await _store.session.db.transaction((transaction) async {
        final inserted = await RecurringRule.db.insertRow(
          _store.session,
          RecurringRule(
            accountId: accountId,
            categoryId: categoryId,
            type: type,
            amountMinor: amountMinor,
            foreignAmountMinor: foreignAmountMinor,
            foreignCurrency: normalizedForeignCurrency,
            description: description.trim(),
            frequency: frequency,
            nextDueDate: nextDueDate,
            endDate: endDate,
            autoPost: autoPost,
            active: true,
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          RecurringRule.t.tableName,
          inserted.id!,
        );
        return inserted;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<RecurringRule> updateRule({
    required UuidValue id,
    required UuidValue accountId,
    UuidValue? categoryId,
    required TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
    required bool active,
  }) async {
    try {
      final rule = await _ownedRule(id);
      final normalizedForeignCurrency = foreignCurrency == null
          ? null
          : _validCurrency(foreignCurrency);
      await _validate(
        accountId: accountId,
        categoryId: categoryId,
        type: type,
        amountMinor: amountMinor,
        foreignAmountMinor: foreignAmountMinor,
        foreignCurrency: normalizedForeignCurrency,
        description: description,
        autoPost: autoPost,
      );
      return await _store.session.db.transaction((transaction) async {
        final updated = await RecurringRule.db.updateRow(
          _store.session,
          rule.copyWith(
            accountId: accountId,
            categoryId: categoryId,
            type: type,
            amountMinor: amountMinor,
            foreignAmountMinor: foreignAmountMinor,
            foreignCurrency: normalizedForeignCurrency,
            description: description.trim(),
            frequency: frequency,
            nextDueDate: nextDueDate,
            endDate: endDate,
            autoPost: autoPost,
            active: active,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          RecurringRule.t.tableName,
          updated.id!,
        );
        return updated;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<void> deleteRule(UuidValue id) async {
    try {
      final rule = await _ownedRule(id);
      final now = DateTime.now().toUtc();
      await _store.session.db.transaction((transaction) async {
        await RecurringRule.db.updateRow(
          _store.session,
          rule.copyWith(deletedAt: now, updatedAt: now),
          transaction: transaction,
        );
        await _store.journal(transaction, RecurringRule.t.tableName, rule.id!);
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<RecurringRule> confirm(UuidValue id, {int? amountMinor}) async {
    try {
      final rule = await _ownedRule(id);
      if (rule.nextDueDate.isAfter(DateTime.now().toUtc())) {
        throw PerchException(
          message: "This one isn't due yet.",
          code: logic.PerchErrorCode.recurringNotDueYet.name,
        );
      }
      if (amountMinor != null && amountMinor <= 0) {
        throw PerchException(
          message: 'Amount must be greater than zero.',
          code: logic.PerchErrorCode.amountMustBePositive.name,
        );
      }
      final account = await Account.db.findFirstRow(
        _store.session,
        where: (t) => t.id.equals(rule.accountId) & t.deletedAt.equals(null),
      );
      if (account == null) {
        throw PerchException(
          message: 'Account not found.',
          code: logic.PerchErrorCode.accountNotFound.name,
        );
      }
      return await postLocalOccurrence(
        _store,
        rule,
        account,
        amountMinor: amountMinor,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<RecurringRule> skip(UuidValue id) async {
    try {
      final rule = await _ownedRule(id);
      return await _store.session.db.transaction((transaction) async {
        final updated = await RecurringRule.db.updateRow(
          _store.session,
          advancedLocalRule(rule),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          RecurringRule.t.tableName,
          updated.id!,
        );
        return updated;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  Future<void> _validate({
    required UuidValue accountId,
    required UuidValue? categoryId,
    required TransactionType type,
    required int amountMinor,
    required int? foreignAmountMinor,
    required String? foreignCurrency,
    required String description,
    required bool autoPost,
  }) async {
    if (amountMinor <= 0) {
      throw PerchException(
        message: 'Amount must be greater than zero.',
        code: logic.PerchErrorCode.amountMustBePositive.name,
      );
    }
    if (description.trim().isEmpty) {
      throw PerchException(
        message: 'Give the rule a description.',
        code: logic.PerchErrorCode.recurringDescriptionRequired.name,
      );
    }
    if (type == TransactionType.transfer) {
      throw PerchException(
        message: 'Recurring transfers are not supported yet.',
        code: logic.PerchErrorCode.recurringTransfersUnsupported.name,
      );
    }
    if ((foreignAmountMinor == null) != (foreignCurrency == null)) {
      throw PerchException(
        message: 'A foreign price needs both an amount and a currency.',
        code: logic.PerchErrorCode.foreignPriceIncomplete.name,
      );
    }
    if (foreignAmountMinor != null && foreignAmountMinor <= 0) {
      throw PerchException(
        message: 'Amount must be greater than zero.',
        code: logic.PerchErrorCode.amountMustBePositive.name,
      );
    }
    if (foreignCurrency != null && autoPost) {
      throw PerchException(
        message:
            'Rules with a foreign price need manual confirmation, since '
            "the charge isn't known until the day it's billed.",
        code: logic.PerchErrorCode.foreignPriceRequiresManualConfirm.name,
      );
    }
    final account = await Account.db.findFirstRow(
      _store.session,
      where: (t) => t.id.equals(accountId) & t.deletedAt.equals(null),
    );
    if (account == null) {
      throw PerchException(
        message: 'Account not found.',
        code: logic.PerchErrorCode.accountNotFound.name,
      );
    }
    if (foreignCurrency != null &&
        _validCurrency(foreignCurrency) == account.currency) {
      throw PerchException(
        message:
            "The foreign price must be in a different currency than "
            "the account's (${account.currency}).",
        code: logic.PerchErrorCode.foreignPriceSameCurrency.name,
        args: [account.currency],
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
  }

  Future<RecurringRule> _ownedRule(UuidValue id) async {
    final rule = await RecurringRule.db.findFirstRow(
      _store.session,
      where: (t) => t.id.equals(id) & t.deletedAt.equals(null),
    );
    if (rule == null) {
      throw PerchException(
        message: 'Recurring rule not found.',
        code: logic.PerchErrorCode.recurringRuleNotFound.name,
      );
    }
    return rule;
  }

  String _validCurrency(String code) {
    final normalized = logic.normalizeSupportedCurrency(code);
    if (normalized == null) {
      throw PerchException(
        message: logic.unsupportedCurrencyMessage(code),
        code: logic.PerchErrorCode.unsupportedCurrency.name,
        args: [code],
      );
    }
    return normalized;
  }
}
