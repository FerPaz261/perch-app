import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_balances.dart';
import '../../../core/local/local_store.dart';
import '../domain/account_repository.dart';

/// Local SQLite implementation of [AccountRepository], computing balances via
/// `perch_logic`. Every write journals into the sync outbox in the same
/// transaction.
class LocalAccountRepositoryImpl implements AccountRepository {
  const LocalAccountRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<List<AccountWithBalance>> listWithBalances({
    required bool includeArchived,
  }) async {
    try {
      final converter = await _store.converter();
      return await localAccountsWithBalances(
        _store,
        converter: converter,
        includeArchived: includeArchived,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<Account> createAccount({
    required String name,
    required AccountType type,
    required String currency,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
  }) async {
    try {
      final trimmed = name.trim();
      if (trimmed.isEmpty) {
        throw PerchException(
          message: 'Give the account a name.',
          code: logic.PerchErrorCode.accountNameRequired.name,
        );
      }
      final validatedCurrency = _validCurrency(currency);
      return await _store.session.db.transaction((transaction) async {
        final inserted = await Account.db.insertRow(
          _store.session,
          Account(
            name: trimmed,
            type: type,
            currency: validatedCurrency,
            openingBalanceMinor: openingBalanceMinor,
            openingDate: openingDate,
            iconId: iconId,
            colorIndex: colorIndex,
            archived: false,
          ),
          transaction: transaction,
        );
        await _store.journal(transaction, Account.t.tableName, inserted.id!);
        return inserted;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<Account> updateAccount({
    required UuidValue id,
    required String name,
    required AccountType type,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
    required bool archived,
  }) async {
    try {
      final account = await _ownedAccount(id);
      final trimmed = name.trim();
      if (trimmed.isEmpty) {
        throw PerchException(
          message: 'Give the account a name.',
          code: logic.PerchErrorCode.accountNameRequired.name,
        );
      }
      return await _store.session.db.transaction((transaction) async {
        final updated = await Account.db.updateRow(
          _store.session,
          account.copyWith(
            name: trimmed,
            type: type,
            openingBalanceMinor: openingBalanceMinor,
            openingDate: openingDate,
            iconId: iconId,
            colorIndex: colorIndex,
            archived: archived,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
        await _store.journal(transaction, Account.t.tableName, updated.id!);
        return updated;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<void> deleteAccount(UuidValue id) async {
    try {
      final account = await _ownedAccount(id);
      final now = DateTime.now().toUtc();
      await _store.session.db.transaction((transaction) async {
        final owned = await MoneyTransaction.db.find(
          _store.session,
          where: (t) => t.accountId.equals(id) & t.deletedAt.equals(null),
          transaction: transaction,
        );
        if (owned.isNotEmpty) {
          await MoneyTransaction.db.update(
            _store.session,
            [
              for (final tx in owned)
                tx.copyWith(deletedAt: now, updatedAt: now),
            ],
            transaction: transaction,
          );
          for (final tx in owned) {
            await _store.journal(
              transaction,
              MoneyTransaction.t.tableName,
              tx.id!,
            );
          }
        }
        await Account.db.updateRow(
          _store.session,
          account.copyWith(deletedAt: now, updatedAt: now),
          transaction: transaction,
        );
        await _store.journal(transaction, Account.t.tableName, account.id!);
      });
    } catch (e) {
      throw failureFrom(e);
    }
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

  Future<Account> _ownedAccount(UuidValue id) async {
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
}
