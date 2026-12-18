import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/l10n/l10n.dart';
import '../../../core/privacy/privacy_cubit.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/dates.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/navigation/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/progress_row.dart';
import '../../../core/widgets/money_text.dart';
import '../../../core/theme/tokens.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../../transactions/presentation/widgets/month_pager.dart';
import '../domain/stats_repository.dart';
import 'cubit/stats_cubit.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';

/// Stats tab: a six-month in-vs-out bar chart and the month's spending
/// ranked by category. Series colors are terracotta (expenses) and slate
/// (income) — the CVD-safe pair from the theme (olive vs terracotta is
/// indistinguishable under protanopia); a legend always names them.
class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => StatsCubit(c.read<StatsRepository>())..load(),
      child: const _StatsView(),
    );
  }
}

class _StatsView extends StatelessWidget {
  const _StatsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<StatsCubit>();
    final state = cubit.state;
    final now = DateTime.now();
    final onCurrentMonth = state.year == now.year && state.month == now.month;
    final settingsState = context.watch<SettingsCubit>().state;
    final baseCurrency = settingsState is SettingsLoaded
        ? (settingsState.settings?.baseCurrency ?? 'HNL')
        : 'HNL';

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        centerTitle: true,
        leading: const ShellMenuButton(),
        title: MonthPager(
          year: state.year,
          month: state.month,
          onPrevious: cubit.previousMonth,
          onNext: cubit.nextMonth,
        ),
        actions: [
          if (!onCurrentMonth)
            IconButton(
              icon: const Icon(Icons.today_outlined),
              tooltip: l10n.backToThisMonth,
              onPressed: cubit.goToCurrentMonth,
            ),
        ],
      ),
      body: switch (state) {
        StatsLoading() => const PageSkeleton(chart: true, rows: 5),
        StatsError(:final failure) => EmptyState(
          icon: Icons.cloud_off_outlined,
          title: l10n.bootstrapErrorTitle,
          message: failure.localize(l10n),
          action: OutlinedButton(
            onPressed: cubit.load,
            child: Text(l10n.retry),
          ),
        ),
        final StatsLoaded loaded when loaded.isEmpty => EmptyState(
          art: PerchArt.peek,
          title: l10n.statsEmptyTitle,
          message: l10n.statsEmptyMessage,
        ),
        final StatsLoaded loaded => _StatsBody(
          state: loaded,
          baseCurrency: baseCurrency,
        ),
      },
    );
  }
}

class _StatsBody extends StatelessWidget {
  const _StatsBody({required this.state, required this.baseCurrency});

  final StatsLoaded state;
  final String baseCurrency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: PerchLayout.listMaxWidth),
        child: Column(
          children: [
            Expanded(
              child: Skeletonizer(
                // Paging with stale data on screen: skeleton it in place.
                enabled: state.refreshing,
                child: RefreshIndicator(
                  onRefresh: syncedRefresh(
                    context,
                    () => context.read<StatsCubit>().refresh(),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.only(
                      bottom: PerchSpace.fabClearance,
                    ),
                    children: [
                      _Answer(state: state, baseCurrency: baseCurrency),
                      SectionHeader(l10n.statsInVsOut),
                      _CashflowChart(
                        points: state.cashflow,
                        baseCurrency: baseCurrency,
                      ),
                      SectionHeader(l10n.statsWhereItWent),
                      if (state.spends.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            l10n.statsNoSpending,
                            style: text.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        _RankedSpends(
                          spends: state.spends,
                          baseCurrency: baseCurrency,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Six months of income (slate) vs expenses (terracotta), thin rounded
/// bars with a 2px gap. Tapping a month reveals its numbers above the
/// bars (selective direct labels, not a number on every mark).
class _CashflowChart extends StatefulWidget {
  const _CashflowChart({required this.points, required this.baseCurrency});

  final List<CashflowPoint> points;
  final String baseCurrency;

  @override
  State<_CashflowChart> createState() => _CashflowChartState();
}

class _CashflowChartState extends State<_CashflowChart> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final income = AppColors.transfer(context).color;
    final expense = scheme.primary;
    final reduced = MediaQuery.of(context).disableAnimations;

    var maxValue = 0;
    for (final p in widget.points) {
      if (p.incomeBaseMinor > maxValue) maxValue = p.incomeBaseMinor;
      if (p.expenseBaseMinor > maxValue) maxValue = p.expenseBaseMinor;
    }
    if (maxValue == 0) maxValue = 1;
    final selected = _selected == null ? null : widget.points[_selected!];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: PerchSpace.marginOf(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _LegendDot(color: income, label: context.l10n.activityIncome),
              const SizedBox(width: PerchSpace.lg),
              _LegendDot(color: expense, label: context.l10n.activityExpenses),
            ],
          ),
          SizedBox(
            height: 24,
            child: selected == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      '+${formatMoneyIn(context, selected.incomeBaseMinor, widget.baseCurrency)}'
                      '   −${formatMoneyIn(context, selected.expenseBaseMinor, widget.baseCurrency)}',
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 160,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (i, point) in widget.points.indexed)
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => setState(
                        () => _selected = _selected == i ? null : i,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _Bar(
                                    fraction: point.incomeBaseMinor / maxValue,
                                    color: income,
                                    emphasized:
                                        _selected == null || _selected == i,
                                    reduced: reduced,
                                  ),
                                  const SizedBox(width: 2),
                                  _Bar(
                                    fraction: point.expenseBaseMinor / maxValue,
                                    color: expense,
                                    emphasized:
                                        _selected == null || _selected == i,
                                    reduced: reduced,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              Dates.shortMonthName(context, point.month),
                              style: text.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.fraction,
    required this.color,
    required this.emphasized,
    required this.reduced,
  });

  final double fraction;
  final Color color;
  final bool emphasized;
  final bool reduced;

  @override
  Widget build(BuildContext context) {
    // Bars keep a 2px foot so zero months still read as "measured".
    return LayoutBuilder(
      builder: (context, constraints) => AnimatedContainer(
        duration: reduced ? Duration.zero : PerchMotion.medium,
        curve: PerchMotion.standard,
        width: 12,
        height: (constraints.maxHeight * fraction).clamp(
          2,
          constraints.maxHeight,
        ),
        decoration: BoxDecoration(
          color: emphasized ? color : color.withValues(alpha: 0.35),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: text.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// Ranked category spending: one hue (terracotta), identity carried by the
/// icon + name on each row, top eight then "Other".
class _RankedSpends extends StatelessWidget {
  const _RankedSpends({required this.spends, required this.baseCurrency});

  final List<CategorySpend> spends;
  final String baseCurrency;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final top = spends.take(8).toList();
    final otherMinor = spends
        .skip(8)
        .fold(0, (sum, s) => sum + s.spentBaseMinor);
    final maxMinor = top.isEmpty ? 1 : top.first.spentBaseMinor;

    Widget row({
      required IconData icon,
      required String name,
      required int minor,
    }) {
      final fraction = (minor / maxMinor).clamp(0.0, 1.0);
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: PerchSpace.marginOf(context),
          vertical: PerchSpace.sm,
        ),
        child: MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 20, color: scheme.onSurfaceVariant),
                  const SizedBox(width: PerchSpace.sm),
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyLarge,
                    ),
                  ),
                  const SizedBox(width: PerchSpace.sm),
                  MoneyText(minor, baseCurrency),
                ],
              ),
              const SizedBox(height: PerchSpace.xs),
              // One hue: length carries magnitude, words carry identity.
              ProgressBar(fraction: fraction, color: scheme.primary),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        for (final spend in top)
          row(
            icon: AppIcons.of(spend.category.iconId),
            name: spend.category.name,
            minor: spend.spentBaseMinor,
          ),
        if (otherMinor > 0)
          row(
            icon: Icons.category_outlined,
            name: context.l10n.statsOther,
            minor: otherMinor,
          ),
      ],
    );
  }
}

/// Monthly spending headline and month-over-month comparison line.
class _Answer extends StatelessWidget {
  const _Answer({required this.state, required this.baseCurrency});

  final StatsLoaded state;
  final String baseCurrency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final margin = PerchSpace.marginOf(context);
    final change = state.spentChangeMinor;
    final cashflow = state.cashflow;
    final previousMonth = cashflow.length < 2
        ? null
        : Dates.monthName(context, cashflow[cashflow.length - 2].month);
    final line = change == null || previousMonth == null
        ? null
        : change < 0
        ? l10n.statsLessThan(
            formatMoneyIn(context, -change, baseCurrency),
            previousMonth,
          )
        : change > 0
        ? l10n.statsMoreThan(
            formatMoneyIn(context, change, baseCurrency),
            previousMonth,
          )
        : l10n.statsSameAs(previousMonth);

    return Padding(
      padding: EdgeInsets.fromLTRB(margin, PerchSpace.xl, margin, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.statsYouSpent(
              formatMoneyIn(context, state.spentMinor, baseCurrency),
            ),
            style: text.headlineSmall?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (line != null) ...[
            const SizedBox(height: PerchSpace.xs),
            Text(
              line,
              style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }
}
