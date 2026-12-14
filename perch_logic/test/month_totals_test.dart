import 'package:perch_logic/perch_logic.dart';
import 'package:uuid/uuid_value.dart';
import 'package:test/test.dart';

void main() {
  group('monthTotals', () {
    final converter = CurrencyConverterCore(
      baseCurrency: 'HNL',
      ratesByQuote: {'USD': 26.0},
    );

    final categoryFood = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000c',
    );
    final categoryTransport = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000d',
    );
    final accountA = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000a',
    );
    final accountB = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000b',
    );

    test('sums income in base currency', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 50000, // 50000 HNL
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 1),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 100, // 100 USD = 2600 HNL
          currency: 'USD',
          date: DateTime.utc(2026, 7, 2),
        ),
      ];
      final totals = monthTotals(txs, converter);
      expect(totals.incomeBaseMinor, 50000 + 2600);
      expect(totals.expenseBaseMinor, 0);
    });

    test('sums expense in base currency', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 20000, // 20000 HNL
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 1),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 150, // 150 USD = 3900 HNL
          currency: 'USD',
          date: DateTime.utc(2026, 7, 2),
        ),
      ];
      final totals = monthTotals(txs, converter);
      expect(totals.incomeBaseMinor, 0);
      expect(totals.expenseBaseMinor, 20000 + 3900);
    });

    test('excludes transfers from totals', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.transfer,
          amountMinor: 30000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 1),
          counterAccountId: accountB,
        ),
      ];
      final totals = monthTotals(txs, converter);
      expect(totals.incomeBaseMinor, 0);
      expect(totals.expenseBaseMinor, 0);
      expect(totals.spentByCategory, isEmpty);
    });

    test('categorized expenses land in spentByCategory', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 20000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 1),
          categoryId: categoryFood,
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 100, // 100 USD = 2600 HNL
          currency: 'USD',
          date: DateTime.utc(2026, 7, 2),
          categoryId: categoryTransport,
        ),
      ];
      final totals = monthTotals(txs, converter);
      expect(totals.expenseBaseMinor, 20000 + 2600);
      expect(totals.spentByCategory[categoryFood], 20000);
      expect(totals.spentByCategory[categoryTransport], 2600);
    });

    test(
      'uncategorized expenses count in expenseBaseMinor but not in spentByCategory',
      () {
        final txs = [
          TxEntry(
            accountId: accountA,
            kind: TxKind.expense,
            amountMinor: 10000,
            currency: 'HNL',
            date: DateTime.utc(2026, 7, 1),
            categoryId: categoryFood,
          ),
          TxEntry(
            accountId: accountA,
            kind: TxKind.expense,
            amountMinor: 5000,
            currency: 'HNL',
            date: DateTime.utc(2026, 7, 2),
            categoryId: null,
          ),
        ];
        final totals = monthTotals(txs, converter);
        expect(totals.expenseBaseMinor, 15000);
        expect(totals.spentByCategory[categoryFood], 10000);
        expect(totals.spentByCategory.length, 1);
      },
    );

    test('multiple categorized expenses accumulate per category', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 12000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 1),
          categoryId: categoryFood,
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 8000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 2),
          categoryId: categoryFood,
        ),
      ];
      final totals = monthTotals(txs, converter);
      expect(totals.spentByCategory[categoryFood], 20000);
    });

    test('empty list returns zeros', () {
      final totals = monthTotals([], converter);
      expect(totals.incomeBaseMinor, 0);
      expect(totals.expenseBaseMinor, 0);
      expect(totals.spentByCategory, isEmpty);
    });
  });
}
