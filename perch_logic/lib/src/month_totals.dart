import 'package:uuid/uuid_value.dart';

import 'currency.dart';
import 'tx_entry.dart';

/// Income/expense totals in base currency plus expense-by-category, folded
/// from one month of transactions. Transfers move money between accounts and
/// are excluded from totals.
class MonthTotals {
  const MonthTotals({
    required this.incomeBaseMinor,
    required this.expenseBaseMinor,
    required this.spentByCategory,
  });

  final int incomeBaseMinor;
  final int expenseBaseMinor;

  /// Expense total per category id, in base currency; uncategorized
  /// expenses count toward [expenseBaseMinor] but appear under no key.
  final Map<UuidValue, int> spentByCategory;
}

MonthTotals monthTotals(
  Iterable<TxEntry> transactions,
  CurrencyConverterCore converter,
) {
  var income = 0;
  var expense = 0;
  final spentByCategory = <UuidValue, int>{};
  for (final tx in transactions) {
    switch (tx.kind) {
      case TxKind.income:
        income += converter.toBase(tx.amountMinor, tx.currency);
      case TxKind.expense:
        final inBase = converter.toBase(tx.amountMinor, tx.currency);
        expense += inBase;
        final categoryId = tx.categoryId;
        if (categoryId != null) {
          spentByCategory[categoryId] =
              (spentByCategory[categoryId] ?? 0) + inBase;
        }
      case TxKind.transfer:
        break;
    }
  }
  return MonthTotals(
    incomeBaseMinor: income,
    expenseBaseMinor: expense,
    spentByCategory: spentByCategory,
  );
}
