import 'package:perch_logic/perch_logic.dart';
import 'package:test/test.dart';

void main() {
  group('advanceDueDate', () {
    test('weekly adds 7 days', () {
      expect(
        advanceDueDate(DateTime.utc(2026, 7, 11), Frequency.weekly),
        DateTime.utc(2026, 7, 18),
      );
    });

    test('biweekly adds 14 days', () {
      expect(
        advanceDueDate(DateTime.utc(2026, 7, 11), Frequency.biweekly),
        DateTime.utc(2026, 7, 25),
      );
    });

    test('monthly keeps the day', () {
      expect(
        advanceDueDate(DateTime.utc(2026, 7, 15), Frequency.monthly),
        DateTime.utc(2026, 8, 15),
      );
    });

    test('monthly clamps to shorter months', () {
      expect(
        advanceDueDate(DateTime.utc(2026, 1, 31), Frequency.monthly),
        DateTime.utc(2026, 2, 28),
      );
    });

    test('monthly rolls over the year', () {
      expect(
        advanceDueDate(DateTime.utc(2026, 12, 20), Frequency.monthly),
        DateTime.utc(2027, 1, 20),
      );
    });

    test('yearly clamps Feb 29 outside leap years', () {
      expect(
        advanceDueDate(DateTime.utc(2028, 2, 29), Frequency.yearly),
        DateTime.utc(2029, 2, 28),
      );
    });
  });

  group('advanceOccurrence', () {
    test('advances one period and stays active without an end date', () {
      final result = advanceOccurrence(
        nextDueDate: DateTime.utc(2026, 7, 1),
        frequency: Frequency.monthly,
        active: true,
      );
      expect(result.nextDueDate, DateTime.utc(2026, 8, 1));
      expect(result.active, isTrue);
    });

    test('deactivates once the next date passes the end date', () {
      final result = advanceOccurrence(
        nextDueDate: DateTime.utc(2026, 7, 1),
        frequency: Frequency.monthly,
        active: true,
        endDate: DateTime.utc(2026, 7, 15),
      );
      expect(result.nextDueDate, DateTime.utc(2026, 8, 1));
      expect(result.active, isFalse);
    });

    test('stays active when the next date lands on the end date', () {
      final result = advanceOccurrence(
        nextDueDate: DateTime.utc(2026, 7, 1),
        frequency: Frequency.monthly,
        active: true,
        endDate: DateTime.utc(2026, 8, 1),
      );
      expect(result.nextDueDate, DateTime.utc(2026, 8, 1));
      expect(result.active, isTrue);
    });

    test('preserves active=false input', () {
      final result = advanceOccurrence(
        nextDueDate: DateTime.utc(2026, 7, 1),
        frequency: Frequency.monthly,
        active: false,
      );
      expect(result.active, isFalse);
    });

    test('weekly advances correctly within advanceOccurrence', () {
      final result = advanceOccurrence(
        nextDueDate: DateTime.utc(2026, 7, 11),
        frequency: Frequency.weekly,
        active: true,
      );
      expect(result.nextDueDate, DateTime.utc(2026, 7, 18));
    });

    test('biweekly advances correctly within advanceOccurrence', () {
      final result = advanceOccurrence(
        nextDueDate: DateTime.utc(2026, 7, 11),
        frequency: Frequency.biweekly,
        active: true,
      );
      expect(result.nextDueDate, DateTime.utc(2026, 7, 25));
    });
  });
}
