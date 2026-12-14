import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/privacy/privacy_cubit.dart';
import '../../../../core/strings/app_strings.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/progress_row.dart';

/// The encouraging one-liner under a plan: reached, amount to go, or the
/// monthly pace that lands on the target date.
String planPaceLine(
  BuildContext context,
  ProjectWithProgress plan,
  String baseCurrency, {
  DateTime? now,
}) {
  final remaining = plan.project.targetAmountMinor - plan.savedMinor;
  if (remaining <= 0) return AppStrings.planReached;
  final target = plan.project.targetDate;
  final n = now ?? DateTime.now();
  final monthsLeft = target == null
      ? 0
      : (target.year - n.year) * 12 + (target.month - n.month);
  if (target == null || monthsLeft <= 0) {
    return AppStrings.planToGo(formatMoneyIn(context, remaining, baseCurrency));
  }
  final perMonth = (remaining / monthsLeft).ceil();
  final monthLabel = target.year == n.year
      ? AppStrings.monthNames[target.month - 1]
      : '${AppStrings.monthNames[target.month - 1]} ${target.year}';
  return AppStrings.planMonthlyPace(
    formatMoneyIn(context, perMonth, baseCurrency),
    monthLabel,
  );
}

/// A plan's [ProgressRing]: `primary` while saving, `tertiary` once the
/// target is reached.
class PlanRing extends StatelessWidget {
  const PlanRing({
    super.key,
    required this.plan,
    this.size = 64,
    this.strokeWidth = 6,
  });

  final ProjectWithProgress plan;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final target = plan.project.targetAmountMinor;
    final reached = plan.savedMinor >= target;
    return ProgressRing(
      fraction: target == 0 ? 1.0 : plan.savedMinor / target,
      color: reached ? scheme.tertiary : scheme.primary,
      icon: AppIcons.of(plan.project.iconId),
      size: size,
      strokeWidth: strokeWidth,
    );
  }
}
