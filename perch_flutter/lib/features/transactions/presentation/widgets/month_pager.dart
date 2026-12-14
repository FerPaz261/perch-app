import 'package:material_ui/material_ui.dart';

import '../../../../core/strings/app_strings.dart';
import '../../../../core/utils/dates.dart';
import '../../../../core/theme/tokens.dart';

/// Month switcher (`◂ July 2026 ▸`) sized for an AppBar title or inline header.
class MonthPager extends StatelessWidget {
  const MonthPager({
    super.key,
    required this.year,
    required this.month,
    required this.onPrevious,
    required this.onNext,
  });

  final int year;
  final int month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          tooltip: AppStrings.previousMonth,
          onPressed: onPrevious,
        ),
        // Narrow phones + app bar actions: shrink rather than overflow.
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: AnimatedSwitcher(
              duration: PerchMotion.of(context, PerchMotion.short),
              switchInCurve: PerchMotion.standard,
              switchOutCurve: PerchMotion.standard,
              // K13: titleLarge wherever the pager sits (app bar or body).
              child: Text(
                Dates.monthTitle(year, month),
                key: ValueKey('$year-$month'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          tooltip: AppStrings.nextMonth,
          onPressed: onNext,
        ),
      ],
    );
  }
}
