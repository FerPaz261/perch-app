/// Mirror of the generated RecurrenceFrequency enums; adapters map by name
/// with `Frequency.values.byName`.
enum Frequency { weekly, biweekly, monthly, yearly }

/// The next due date one period after [due]. Monthly/yearly clamp to the
/// last day of shorter months (Jan 31 -> Feb 28), which can drift the
/// anchor day; acceptable for v1.
DateTime advanceDueDate(DateTime due, Frequency frequency) {
  switch (frequency) {
    case Frequency.weekly:
      return due.add(const Duration(days: 7));
    case Frequency.biweekly:
      return due.add(const Duration(days: 14));
    case Frequency.monthly:
      return _addMonths(due, 1);
    case Frequency.yearly:
      return _addMonths(due, 12);
  }
}

DateTime _addMonths(DateTime date, int months) {
  final zeroBased = date.month - 1 + months;
  final year = date.year + zeroBased ~/ 12;
  final month = zeroBased % 12 + 1;
  final lastDay = DateTime.utc(year, month + 1, 0).day;
  final day = date.day > lastDay ? lastDay : date.day;
  return DateTime.utc(year, month, day);
}

/// One confirmed/posted/skipped occurrence: the advanced due date, and
/// whether the rule stays active (it turns off once the next occurrence
/// passes [endDate]).
({DateTime nextDueDate, bool active}) advanceOccurrence({
  required DateTime nextDueDate,
  required Frequency frequency,
  required bool active,
  DateTime? endDate,
}) {
  final next = advanceDueDate(nextDueDate, frequency);
  final expired = endDate != null && next.isAfter(endDate);
  return (nextDueDate: next, active: !expired && active);
}
