import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/privacy/privacy_cubit.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/utils/money.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/hero_block.dart';
import '../../../core/widgets/ledger_row.dart';
import '../../../core/widgets/progress_row.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../../core/navigation/app_drawer.dart';
import '../../../core/widgets/money_text.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../../transactions/presentation/widgets/month_pager.dart';
import '../domain/budget_repository.dart';
import 'cubit/budgets_cubit.dart';
import 'cubit/budgets_state.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/widgets/adaptive_sheet.dart';

/// Budgets tab: month pager, the "left to spend" headline, per-category
/// progress with the remaining amount as the headline (over budget is said
/// in words with an error-container tint — never a bare red bar), and
/// unbudgeted categories suggested below.
class BudgetsScreen extends StatelessWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => BudgetsCubit(c.read<BudgetRepository>())..load(),
      child: const _BudgetsView(),
    );
  }
}

class _BudgetsView extends StatelessWidget {
  const _BudgetsView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<BudgetsCubit>();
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
              tooltip: AppStrings.backToThisMonth,
              onPressed: cubit.goToCurrentMonth,
            ),
        ],
      ),
      body: switch (state) {
        BudgetsLoading() => const PageSkeleton(hero: true, progress: true),
        BudgetsError(:final message) => EmptyState(
          icon: Icons.cloud_off_outlined,
          title: AppStrings.bootstrapErrorTitle,
          message: message,
          action: OutlinedButton(
            onPressed: cubit.load,
            child: const Text(AppStrings.retry),
          ),
        ),
        final BudgetsLoaded loaded => _BudgetsBody(
          state: loaded,
          baseCurrency: baseCurrency,
        ),
      },
    );
  }
}

class _BudgetsBody extends StatelessWidget {
  const _BudgetsBody({required this.state, required this.baseCurrency});

  final BudgetsLoaded state;
  final String baseCurrency;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final budgeted = state.budgeted;
    final unbudgeted = state.unbudgeted;
    final margin = PerchSpace.marginOf(context);

    if (state.statuses.isEmpty) {
      return const EmptyState(
        art: PerchArt.sprig,
        title: AppStrings.budgetsEmptyTitle,
        message: AppStrings.budgetsEmptyMessage,
      );
    }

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
                    () => context.read<BudgetsCubit>().refresh(),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.only(
                      bottom: PerchSpace.fabClearance,
                    ),
                    children: [
                      if (budgeted.isEmpty)
                        EmptyState(
                          art: PerchArt.sprig,
                          title: AppStrings.budgetsEmptyTitle,
                          message: AppStrings.budgetsEmptyMessage,
                          action: unbudgeted.isEmpty
                              ? null
                              : FilledButton.icon(
                                  onPressed: () => _editBudget(
                                    context,
                                    unbudgeted.first,
                                  ),
                                  icon: const Icon(Icons.add),
                                  label: const Text(AppStrings.setBudget),
                                ),
                        )
                      else ...[
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            margin,
                            PerchSpace.lg,
                            margin,
                            PerchSpace.sm,
                          ),
                          child: _hero(context, text, scheme),
                        ),
                        for (final status in budgeted)
                          _budgetRow(context, status, scheme),
                      ],
                      if (unbudgeted.isNotEmpty) ...[
                        const SectionHeader(
                          AppStrings.budgetsNotBudgeted,
                          quiet: true,
                        ),
                        for (final status in unbudgeted)
                          LedgerRow(
                            onTap: () => _editBudget(context, status),
                            leading: _avatar(status, scheme),
                            title: status.category.name,
                            meta: status.spentMinor == 0
                                ? null
                                : AppStrings.spentThisMonth(
                                    formatMoneyIn(
                                      context,
                                      status.spentMinor,
                                      baseCurrency,
                                    ),
                                  ),
                            trailing: Text(
                              AppStrings.setBudget,
                              style: text.labelLarge?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ),
                      ],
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

  /// Monthly budget summary hero: remaining amount and days left.
  Widget _hero(BuildContext context, TextTheme text, ColorScheme scheme) {
    final on = scheme.onPrimaryContainer;
    final left = state.leftToSpendMinor;
    final days = state.daysToGo(DateTime.now());
    final supporting = [
      AppStrings.ofTotal(
        formatMoneyIn(context, state.budgetTotalMinor, baseCurrency),
      ),
      if (days != null) AppStrings.daysToGo(days),
    ].join(' · ');
    return HeroBlock(
      label: AppStrings.budgetsLeftToSpendIn(
        AppStrings.monthNames[state.month - 1],
      ),
      value: left >= 0
          ? MoneyText(left, baseCurrency, style: text.displaySmall, color: on)
          // Over overall: warning icon + text instead of a red panel.
          : Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: on),
                const SizedBox(width: PerchSpace.sm),
                Flexible(
                  child: Text(
                    AppStrings.budgetOver(
                      formatMoneyIn(context, -left, baseCurrency),
                    ),
                    style: text.headlineMedium?.copyWith(
                      color: on,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ),
      supporting: Text(supporting),
    );
  }

  Widget _budgetRow(
    BuildContext context,
    BudgetStatus status,
    ColorScheme scheme,
  ) {
    final budget = status.budgetMinor!;
    final remaining = budget - status.spentMinor;
    final over = remaining < 0;
    return ProgressRow(
      onTap: () => _editBudget(context, status),
      leading: _avatar(status, scheme),
      title: status.category.name,
      status: over
          ? AppStrings.budgetOver(
              formatMoneyIn(context, -remaining, baseCurrency),
            )
          : AppStrings.budgetLeft(
              formatMoneyIn(context, remaining, baseCurrency),
            ),
      over: over,
      fraction: budget == 0 ? 1.0 : status.spentMinor / budget,
      caption: AppStrings.budgetSpentOf(
        formatMoneyIn(context, status.spentMinor, baseCurrency),
        formatMoneyIn(context, budget, baseCurrency),
      ),
    );
  }

  Widget _avatar(BudgetStatus status, ColorScheme scheme) => LedgerAvatar(
    icon: AppIcons.of(status.category.iconId),
    background: scheme.surfaceContainerHighest,
    foreground: scheme.onSurfaceVariant,
  );

  Future<void> _editBudget(BuildContext context, BudgetStatus status) async {
    final cubit = context.read<BudgetsCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final result = await showPerchSheet<String>(
      context,
      builder: (_) => _BudgetSheet(
        status: status,
        baseCurrency: baseCurrency,
        cubit: cubit,
      ),
    );
    if (result != null) {
      messenger.showSnackBar(SnackBar(content: Text(result)));
    }
  }
}

/// Set/edit one category's monthly amount. Pops with a snackbar message on
/// success; server errors show inline.
class _BudgetSheet extends StatefulWidget {
  const _BudgetSheet({
    required this.status,
    required this.baseCurrency,
    required this.cubit,
  });

  final BudgetStatus status;
  final String baseCurrency;
  final BudgetsCubit cubit;

  @override
  State<_BudgetSheet> createState() => _BudgetSheetState();
}

class _BudgetSheetState extends State<_BudgetSheet> {
  late final TextEditingController _amount;
  String? _error;
  bool _submitting = false;

  bool get _hasBudget => widget.status.budgetMinor != null;

  @override
  void initState() {
    super.initState();
    _amount = TextEditingController(
      text: _hasBudget
          ? (widget.status.budgetMinor! / 100).toStringAsFixed(2)
          : '',
    );
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        PerchSpace.xl,
        0,
        PerchSpace.xl,
        PerchSpace.xl + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PerchLayout.formMaxWidth),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    AppIcons.of(widget.status.category.iconId),
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: PerchSpace.md),
                  Expanded(
                    child: Text(
                      widget.status.category.name,
                      style: text.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: PerchSpace.xl),
              TextField(
                controller: _amount,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: AppStrings.budgetAmountLabel,
                  prefixText: '${Money.symbol(widget.baseCurrency)} ',
                  error: FieldError.of(_error),
                ),
                onSubmitted: (_) => _save(),
              ),
              const SizedBox(height: PerchSpace.xl),
              PrimaryButton(
                expand: true,
                onPressed: _submitting ? null : _save,
                child: const Text(AppStrings.saveBudget),
              ),
              if (_hasBudget) ...[
                const SizedBox(height: PerchSpace.sm),
                TextButton(
                  onPressed: _submitting ? null : _remove,
                  style: TextButton.styleFrom(foregroundColor: scheme.error),
                  child: const Text(AppStrings.removeBudget),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    final amount = Money.parse(_amount.text);
    if (amount == null || amount <= 0) {
      setState(() => _error = AppStrings.budgetAmountInvalid);
      return;
    }
    setState(() {
      _error = null;
      _submitting = true;
    });
    final error = await widget.cubit.saveBudget(
      categoryId: widget.status.category.id!,
      amountMinor: amount,
    );
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _error = error;
        _submitting = false;
      });
      return;
    }
    Navigator.of(context).pop(AppStrings.budgetSaved);
  }

  Future<void> _remove() async {
    setState(() {
      _error = null;
      _submitting = true;
    });
    final error = await widget.cubit.removeBudget(widget.status.category.id!);
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _error = error;
        _submitting = false;
      });
      return;
    }
    Navigator.of(context).pop(AppStrings.budgetRemoved);
  }
}
