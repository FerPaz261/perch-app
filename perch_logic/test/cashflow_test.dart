import 'package:perch_logic/perch_logic.dart';
import 'package:uuid/uuid_value.dart';
import 'package:test/test.dart';

void main() {
  group('cashflowBuckets', () {
    final converter = CurrencyConverterCore(
      baseCurrency: 'HNL',
      ratesByQuote: {'USD': 26.0},
    );

    final accountA = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000a',
    );

    test('returns exactly span buckets', () {
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 6,
        transactions: [],
        converter: converter,
      );
      expect(buckets.length, 6);
    });

    test('returns buckets oldest first', () {
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 3,
        transactions: [],
        converter: converter,
      );
      expect(buckets[0].year, 2026);
      expect(buckets[0].month, 5);
      expect(buckets[1].year, 2026);
      expect(buckets[1].month, 6);
      expect(buckets[2].year, 2026);
      expect(buckets[2].month, 7);
    });

    test('returns zeros when no transactions', () {
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 3,
        transactions: [],
        converter: converter,
      );
      for (final bucket in buckets) {
        expect(bucket.incomeBaseMinor, 0);
        expect(bucket.expenseBaseMinor, 0);
      }
    });

    test('buckets transactions into the right year/month', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 50000,
          currency: 'HNL',
          date: DateTime.utc(2026, 5, 15),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 10000,
          currency: 'HNL',
          date: DateTime.utc(2026, 6, 10),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 30000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 20),
        ),
      ];
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 3,
        transactions: txs,
        converter: converter,
      );
      expect(buckets[0].incomeBaseMinor, 50000); // May
      expect(buckets[1].expenseBaseMinor, 10000); // June
      expect(buckets[2].incomeBaseMinor, 30000); // July
    });

    test('ignores transactions outside the window', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 50000,
          currency: 'HNL',
          date: DateTime.utc(2026, 4, 15),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 30000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 20),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 20000,
          currency: 'HNL',
          date: DateTime.utc(2026, 8, 25),
        ),
      ];
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 3,
        transactions: txs,
        converter: converter,
      );
      expect(buckets[0].incomeBaseMinor, 0); // May - tx is in April
      expect(buckets[1].incomeBaseMinor, 0); // June - no tx
      expect(buckets[2].incomeBaseMinor, 30000); // July - only this is included
    });

    test('spans across a year boundary correctly', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 40000,
          currency: 'HNL',
          date: DateTime.utc(2025, 9, 15),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 50000,
          currency: 'HNL',
          date: DateTime.utc(2026, 2, 20),
        ),
      ];
      final buckets = cashflowBuckets(
        year: 2026,
        month: 2,
        span: 6,
        transactions: txs,
        converter: converter,
      );
      // Buckets should span from 2025-09 to 2026-02
      expect(buckets[0].year, 2025);
      expect(buckets[0].month, 9);
      expect(buckets[0].incomeBaseMinor, 40000);
      expect(buckets[5].year, 2026);
      expect(buckets[5].month, 2);
      expect(buckets[5].incomeBaseMinor, 50000);
    });

    test('converts cross-currency transactions correctly', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 100, // 100 USD = 2600 HNL
          currency: 'USD',
          date: DateTime.utc(2026, 7, 10),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 50, // 50 USD = 1300 HNL
          currency: 'USD',
          date: DateTime.utc(2026, 7, 15),
        ),
      ];
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 1,
        transactions: txs,
        converter: converter,
      );
      expect(buckets[0].incomeBaseMinor, 2600);
      expect(buckets[0].expenseBaseMinor, 1300);
    });

    test('excludes transfers from totals', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.transfer,
          amountMinor: 30000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 10),
          counterAccountId: UuidValue.fromString(
            '018f0000-0000-7000-8000-00000000000b',
          ),
        ),
      ];
      final buckets = cashflowBuckets(
        year: 2026,
        month: 7,
        span: 1,
        transactions: txs,
        converter: converter,
      );
      expect(buckets[0].incomeBaseMinor, 0);
      expect(buckets[0].expenseBaseMinor, 0);
    });
  });
}
