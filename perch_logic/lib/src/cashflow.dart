import 'currency.dart';
import 'tx_entry.dart';

/// One calendar month's income and expenses in base currency.
class CashflowBucket {
  CashflowBucket({
    required this.year,
    required this.month,
    this.incomeBaseMinor = 0,
    this.expenseBaseMinor = 0,
  });

  final int year;
  final int month;
  int incomeBaseMinor;
  int expenseBaseMinor;
}

/// Income and expenses for the [span] calendar months ending at
/// [year]/[month], oldest first. Months without entries come back as zeros
/// so charts keep a steady axis. Transactions outside the window are
/// ignored.
List<CashflowBucket> cashflowBuckets({
  required int year,
  required int month,
  required int span,
  required Iterable<TxEntry> transactions,
  required CurrencyConverterCore converter,
}) {
  final buckets = <String, CashflowBucket>{};
  for (var i = 0; i < span; i++) {
    final m = DateTime.utc(year, month - span + 1 + i);
    buckets['${m.year}-${m.month}'] = CashflowBucket(
      year: m.year,
      month: m.month,
    );
  }
  for (final tx in transactions) {
    final bucket = buckets['${tx.date.year}-${tx.date.month}'];
    if (bucket == null) continue;
    switch (tx.kind) {
      case TxKind.income:
        bucket.incomeBaseMinor += converter.toBase(tx.amountMinor, tx.currency);
      case TxKind.expense:
        bucket.expenseBaseMinor += converter.toBase(
          tx.amountMinor,
          tx.currency,
        );
      case TxKind.transfer:
        break;
    }
  }
  return buckets.values.toList();
}
