import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import 'local_store.dart';

/// All live accounts with balances in their own currency and in the user's
/// base currency, read from the local SQLite store.
/// Balance = openingBalanceMinor + signed transaction sums (computed by `perch_logic`).
Future<List<AccountWithBalance>> localAccountsWithBalances(
  LocalStore store, {
  required logic.CurrencyConverterCore converter,
  bool includeArchived = false,
}) async {
  final accounts = await Account.db.find(
    store.session,
    where: (t) {
      var expr = t.deletedAt.equals(null);
      if (!includeArchived) expr = expr & t.archived.equals(false);
      return expr;
    },
    orderBy: (t) => t.createdAt,
  );
  if (accounts.isEmpty) return [];

  final transactions = await MoneyTransaction.db.find(
    store.session,
    where: (t) => t.deletedAt.equals(null),
  );
  final deltas = logic.balanceDeltas(transactions.asTxEntries);
  return [
    for (final account in accounts)
      () {
        final balance = account.openingBalanceMinor + (deltas[account.id] ?? 0);
        return AccountWithBalance(
          account: account,
          balanceMinor: balance,
          balanceBaseMinor: store.guard(
            () => converter.toBase(balance, account.currency),
          ),
        );
      }(),
  ];
}
