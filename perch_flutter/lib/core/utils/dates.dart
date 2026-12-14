import '../strings/app_strings.dart';

/// Date formatting helpers. All names come from [AppStrings] so the copy
/// stays in one place.
abstract final class Dates {
  /// `July 2026` — the month pager title.
  static String monthTitle(int year, int month) =>
      '${AppStrings.monthNames[month - 1]} $year';

  /// `Wednesday, Jul 9` — day group headers; `Today`/`Yesterday` when close.
  static String dayHeader(DateTime date, {DateTime? now}) {
    final today = _dateOnly(now ?? DateTime.now());
    final day = _dateOnly(date);
    if (day == today) return AppStrings.today;
    if (day == today.subtract(const Duration(days: 1))) {
      return AppStrings.yesterday;
    }
    final weekday = AppStrings.weekdayNames[date.weekday - 1];
    final month = AppStrings.shortMonthNames[date.month - 1];
    return '$weekday, $month ${date.day}';
  }

  /// `Jul 9, 2026`.
  static String shortDate(DateTime date) =>
      '${AppStrings.shortMonthNames[date.month - 1]} ${date.day}, ${date.year}';

  /// `Friday, July 11` — the Home greeting's date line.
  static String fullDate(DateTime date) =>
      '${AppStrings.weekdayNames[date.weekday - 1]}, '
      '${AppStrings.monthNames[date.month - 1]} ${date.day}';

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}
