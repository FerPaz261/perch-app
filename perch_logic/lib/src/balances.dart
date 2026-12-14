import 'package:uuid/uuid_value.dart';

import 'tx_entry.dart';

/// Signed balance change per account id from live transactions.
/// Balance = openingBalanceMinor + the account's delta.
Map<UuidValue, int> balanceDeltas(Iterable<TxEntry> transactions) {
  final deltas = <UuidValue, int>{};
  void add(UuidValue accountId, int amount) {
    deltas[accountId] = (deltas[accountId] ?? 0) + amount;
  }

  for (final tx in transactions) {
    switch (tx.kind) {
      case TxKind.income:
        add(tx.accountId, tx.amountMinor);
      case TxKind.expense:
        add(tx.accountId, -tx.amountMinor);
      case TxKind.transfer:
        add(tx.accountId, -tx.amountMinor);
        final counterId = tx.counterAccountId;
        if (counterId != null) {
          add(counterId, tx.counterAmountMinor ?? tx.amountMinor);
        }
    }
  }
  return deltas;
}
