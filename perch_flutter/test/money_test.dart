import 'package:flutter_test/flutter_test.dart';
import 'package:perch_flutter/core/utils/money.dart';

void main() {
  group('Money.format', () {
    test('groups thousands and pads cents', () {
      expect(Money.format(125050, 'HNL'), 'L 1,250.50');
      expect(Money.format(100000000, 'USD'), r'$ 1,000,000.00');
    });

    test('zero and small amounts', () {
      expect(Money.format(0, 'HNL'), 'L 0.00');
      expect(Money.format(5, 'HNL'), 'L 0.05');
    });

    test('negative amounts carry the minus', () {
      expect(Money.format(-4500, 'USD'), r'-$ 45.00');
    });

    test('showPlus prefixes positive amounts only', () {
      expect(Money.format(4500, 'HNL', showPlus: true), '+L 45.00');
      expect(Money.format(-4500, 'HNL', showPlus: true), '-L 45.00');
    });
  });

  group('Money.parse', () {
    test('plain and decimal input', () {
      expect(Money.parse('45'), 4500);
      expect(Money.parse('1250.5'), 125050);
      expect(Money.parse('1,250.50'), 125050);
    });

    test('negative input', () {
      expect(Money.parse('-45'), -4500);
    });

    test('rejects garbage', () {
      expect(Money.parse(''), isNull);
      expect(Money.parse('abc'), isNull);
      expect(Money.parse('1.2.3'), isNull);
      expect(Money.parse('1.234'), isNull); // More than two decimals.
    });
  });

  group('Money.convert', () {
    test('rounds to the nearest minor unit immediately', () {
      // $1.00 at 26.1234 L/USD -> L 26.12 (2612 centavos).
      expect(Money.convert(100, 26.1234), 2612);
      // Rounds half up on .5.
      expect(Money.convert(50, 26.01), 1301);
    });
  });
}
