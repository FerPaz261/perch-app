import 'package:perch_logic/perch_logic.dart';
import 'package:uuid/uuid_value.dart';
import 'package:test/test.dart';

void main() {
  group('balanceDeltas', () {
    final accountA = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000a',
    );
    final accountB = UuidValue.fromString(
      '018f0000-0000-7000-8000-00000000000b',
    );

    test('income adds to account', () {
      final tx = TxEntry(
        accountId: accountA,
        kind: TxKind.income,
        amountMinor: 10000,
        currency: 'HNL',
        date: DateTime.utc(2026, 7, 11),
      );
      final deltas = balanceDeltas([tx]);
      expect(deltas[accountA], 10000);
    });

    test('expense subtracts from account', () {
      final tx = TxEntry(
        accountId: accountA,
        kind: TxKind.expense,
        amountMinor: 5000,
        currency: 'HNL',
        date: DateTime.utc(2026, 7, 11),
      );
      final deltas = balanceDeltas([tx]);
      expect(deltas[accountA], -5000);
    });

    test(
      'same-currency transfer moves amount from accountId to counterAccountId',
      () {
        final tx = TxEntry(
          accountId: accountA,
          kind: TxKind.transfer,
          amountMinor: 8000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 11),
          counterAccountId: accountB,
        );
        final deltas = balanceDeltas([tx]);
        expect(deltas[accountA], -8000);
        expect(deltas[accountB], 8000);
      },
    );

    test('cross-currency transfer credits counterAmountMinor', () {
      final tx = TxEntry(
        accountId: accountA,
        kind: TxKind.transfer,
        amountMinor: 300, // 300 HNL
        currency: 'HNL',
        date: DateTime.utc(2026, 7, 11),
        counterAccountId: accountB,
        counterAmountMinor: 1000, // 1000 USD cents
      );
      final deltas = balanceDeltas([tx]);
      expect(deltas[accountA], -300);
      expect(deltas[accountB], 1000);
    });

    test('transfer with null counterAccountId only debits', () {
      final tx = TxEntry(
        accountId: accountA,
        kind: TxKind.transfer,
        amountMinor: 5000,
        currency: 'HNL',
        date: DateTime.utc(2026, 7, 11),
        counterAccountId: null,
      );
      final deltas = balanceDeltas([tx]);
      expect(deltas[accountA], -5000);
      expect(deltas.length, 1);
    });

    test('multiple transactions accumulate per account', () {
      final txs = [
        TxEntry(
          accountId: accountA,
          kind: TxKind.income,
          amountMinor: 50000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 1),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.expense,
          amountMinor: 20000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 2),
        ),
        TxEntry(
          accountId: accountA,
          kind: TxKind.transfer,
          amountMinor: 15000,
          currency: 'HNL',
          date: DateTime.utc(2026, 7, 3),
          counterAccountId: accountB,
        ),
        TxEntry(
          accountId: accountB,
          kind: TxKind.income,
          amountMinor: 10000,
          currency: 'USD',
          date: DateTime.utc(2026, 7, 4),
        ),
      ];
      final deltas = balanceDeltas(txs);
      expect(deltas[accountA], 50000 - 20000 - 15000);
      expect(deltas[accountB], 15000 + 10000);
    });

    test('empty list returns empty deltas', () {
      final deltas = balanceDeltas([]);
      expect(deltas, isEmpty);
    });
  });
}
