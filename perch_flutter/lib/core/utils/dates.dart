import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';

/// Locale-aware date formatting helpers.
abstract final class Dates {
  /// `July 2026` / `Julio de 2026` — the month pager title.
  static String monthTitle(BuildContext context, int year, int month) {
    final tag = _localeTag(context);
    return _capitalize(DateFormat.yMMMM(tag).format(DateTime(year, month)));
  }

  /// `July` / `julio` — standalone or inline month name in the active locale.
  static String monthName(BuildContext context, int month) =>
      DateFormat.MMMM(_localeTag(context)).format(DateTime(2026, month));

  /// `Jul` — compact month label for chart axes.
  static String shortMonthName(BuildContext context, int month) {
    final raw = DateFormat.MMM(
      _localeTag(context),
    ).format(DateTime(2026, month));
    return _capitalize(raw.replaceAll('.', ''));
  }

  /// `Wednesday, Jul 9` / `Miércoles, 9 jul` — day group headers; `Today`/`Hoy`
  /// and `Yesterday`/`Ayer` when close.
  static String dayHeader(
    BuildContext context,
    DateTime date, {
    DateTime? now,
  }) {
    final l10n = context.l10n;
    final today = _dateOnly(now ?? DateTime.now());
    final day = _dateOnly(date);
    if (day == today) return l10n.today;
    if (day == today.subtract(const Duration(days: 1))) {
      return l10n.yesterday;
    }
    final tag = _localeTag(context);
    final weekday = _capitalize(DateFormat.EEEE(tag).format(date));
    final monthDay = DateFormat.MMMd(tag).format(date);
    return '$weekday, $monthDay';
  }

  /// `Jul 9, 2026` / `9 jul 2026`.
  static String shortDate(BuildContext context, DateTime date) =>
      DateFormat.yMMMd(_localeTag(context)).format(date);

  /// `Friday, July 11` / `Viernes, 11 de julio` — the Home greeting date line.
  static String fullDate(BuildContext context, DateTime date) =>
      _capitalize(DateFormat.MMMMEEEEd(_localeTag(context)).format(date));

  /// `Jul 9, 2026 3:45 PM` / `9 jul 2026 3:45 p. m.` — sync timestamps.
  static String dateTime(BuildContext context, DateTime date) =>
      DateFormat.yMMMd(_localeTag(context)).add_jm().format(date);

  static String _localeTag(BuildContext context) =>
      Localizations.localeOf(context).toLanguageTag();

  static String _capitalize(String text) =>
      text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}
