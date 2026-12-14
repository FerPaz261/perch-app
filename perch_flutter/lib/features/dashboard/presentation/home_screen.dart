import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/local/local_store.dart';
import '../../../core/navigation/app_drawer.dart';
import '../../../core/privacy/privacy_cubit.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/count_up_money.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/hero_block.dart';
import '../../../core/widgets/ledger_row.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../../core/widgets/money_text.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/primary_button.dart';
import '../../accounts/presentation/account_detail_screen.dart';
import '../../accounts/presentation/account_form_screen.dart';
import '../../accounts/presentation/accounts_screen.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../../transactions/presentation/cubit/activity_cubit.dart';
import '../../transactions/presentation/transaction_sheet.dart';
import '../../transactions/presentation/widgets/transaction_day_list.dart';
import 'cubit/dashboard_cubit.dart';
import 'cubit/dashboard_state.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/widgets/adaptive_sheet.dart';

/// Home: greeting, the net-worth hero, account cards, this month's
/// movement, and the latest entries — one glance, one truth. Expects a
/// [DashboardCubit] and [ActivityCubit] above it (provided by the shell).
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenActivity,
    required this.onOpenBudgets,
  });

  /// Switches the shell to the Activity tab ("See all" on recent entries).
  final VoidCallback onOpenActivity;

  /// Switches the shell to the Budgets tab ("Budgets left").
  final VoidCallback onOpenBudgets;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<DashboardCubit>();
    final settingsState = context.watch<SettingsCubit>().state;
    final settings = settingsState is SettingsLoaded
        ? settingsState.settings
        : null;

    final amountsHidden = context.watch<PrivacyCubit>().state;

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        leading: const ShellMenuButton(),
        title: Text(_greeting(settings?.displayName)),
        actions: [
          IconButton(
            icon: Icon(
              amountsHidden
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
            tooltip: amountsHidden
                ? AppStrings.showAmounts
                : AppStrings.hideAmounts,
            onPressed: () => context.read<PrivacyCubit>().toggle(),
          ),
        ],
      ),
      body: switch (cubit.state) {
        DashboardLoading() => const PageSkeleton(hero: true),
        DashboardError(:final message) => EmptyState(
          icon: Icons.cloud_off_outlined,
          title: AppStrings.bootstrapErrorTitle,
          message: message,
          action: OutlinedButton(
            onPressed: cubit.load,
            child: const Text(AppStrings.retry),
          ),
        ),
        final DashboardLoaded loaded => _HomeBody(
          state: loaded,
          baseCurrency: settings?.baseCurrency ?? 'HNL',
          onOpenActivity: onOpenActivity,
          onOpenBudgets: onOpenBudgets,
        ),
      },
    );
  }

  String _greeting(String? name) {
    final hour = DateTime.now().hour;
    final base = hour < 12
        ? AppStrings.goodMorning
        : hour < 18
        ? AppStrings.goodAfternoon
        : AppStrings.goodEvening;
    final trimmed = name?.trim();
    return (trimmed == null || trimmed.isEmpty) ? base : '$base, $trimmed';
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({
    required this.state,
    required this.baseCurrency,
    required this.onOpenActivity,
    required this.onOpenBudgets,
  });

  final DashboardLoaded state;
  final String baseCurrency;
  final VoidCallback onOpenActivity;
  final VoidCallback onOpenBudgets;

  /// Each Home section shows at most this many rows, then "See all".
  static const _maxRows = 5;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final summary = state.summary;
    final hasAccounts = summary.accounts.isNotEmpty;
    final margin = PerchSpace.marginOf(context);
    final onHero = scheme.onPrimaryContainer;

    return RefreshIndicator(
      onRefresh: syncedRefresh(context, () => _refreshAll(context)),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PerchLayout.listMaxWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.only(bottom: PerchSpace.fabClearance),
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  margin,
                  PerchSpace.sm,
                  margin,
                  PerchSpace.lg,
                ),
                child: Text(
                  Dates.fullDate(DateTime.now()),
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              // Primary net worth hero block.
              Padding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                child: HeroBlock(
                  label:
                      '${AppStrings.homeNetWorth} · '
                      '${Money.symbol(baseCurrency)}',
                  value: CountUpMoney(
                    minor: summary.netWorthBaseMinor,
                    currency: baseCurrency,
                    style: text.displaySmall,
                    color: onHero,
                  ),
                  supporting: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          MoneyText(
                            state.monthNetBaseMinor,
                            baseCurrency,
                            signed: true,
                            style: text.bodyMedium,
                            color: onHero,
                          ),
                          Text(
                            ' ${AppStrings.homeNetThisMonth}',
                            style: text.bodyMedium?.copyWith(color: onHero),
                          ),
                        ],
                      ),
                      if (summary.currencyTotals.length > 1)
                        Text(
                          [
                            for (final t in summary.currencyTotals)
                              formatMoneyIn(context, t.totalMinor, t.currency),
                          ].join('  ·  '),
                          style: text.bodySmall?.copyWith(color: onHero),
                        ),
                    ],
                  ),
                ),
              ),
              if (!hasAccounts)
                EmptyState(
                  art: PerchArt.emptyNest,
                  title: AppStrings.accountsEmptyTitle,
                  message: AppStrings.accountsEmptyMessage,
                  action: PrimaryButton(
                    onPressed: () => _addAccount(context),
                    icon: const Icon(Icons.add),
                    child: const Text(AppStrings.addAccount),
                  ),
                )
              else ...[
                SectionHeader(
                  AppStrings.homeAccounts,
                  actionLabel: AppStrings.seeAll,
                  onAction: () => _openAccounts(context),
                ),
                for (final entry in summary.accounts.take(_maxRows))
                  _AccountRow(
                    entry: entry,
                    baseCurrency: baseCurrency,
                    onTap: () => _openDetail(context, entry),
                  ),
                LedgerRow(
                  leading: LedgerAvatar(
                    icon: Icons.add,
                    background: scheme.surfaceContainerHighest,
                    foreground: scheme.onSurfaceVariant,
                  ),
                  title: AppStrings.addAccount,
                  onTap: () => _addAccount(context),
                ),
                // Only shown when recurring entries are due.
                if (summary.dueRecurring.isNotEmpty) ...[
                  const SectionHeader(AppStrings.dueSection),
                  for (final rule in summary.dueRecurring)
                    _DueRecurringRow(
                      rule: rule,
                      account: state.accountsById[rule.accountId],
                    ),
                ],
                const SectionHeader(AppStrings.homeThisMonth),
                LedgerRow(
                  title: AppStrings.activityIncome,
                  trailing: MoneyText(
                    summary.monthIncomeBaseMinor,
                    baseCurrency,
                    type: TransactionType.income,
                  ),
                ),
                LedgerRow(
                  title: AppStrings.activityExpenses,
                  trailing: MoneyText(
                    summary.monthExpenseBaseMinor,
                    baseCurrency,
                    type: TransactionType.expense,
                  ),
                ),
                if (state.hasBudgets)
                  LedgerRow(
                    title: AppStrings.homeBudgetsLeft,
                    onTap: onOpenBudgets,
                    trailing: state.budgetsLeftMinor >= 0
                        ? MoneyText(state.budgetsLeftMinor, baseCurrency)
                        : _OverText(
                            AppStrings.budgetOver(
                              formatMoneyIn(
                                context,
                                -state.budgetsLeftMinor,
                                baseCurrency,
                              ),
                            ),
                          ),
                  ),
                SectionHeader(
                  AppStrings.homeRecent,
                  actionLabel: summary.recentTransactions.isEmpty
                      ? null
                      : AppStrings.seeAll,
                  onAction: onOpenActivity,
                ),
                if (summary.recentTransactions.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: margin),
                    child: Text(
                      AppStrings.homeNoRecent,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  )
                else
                  for (final tx in summary.recentTransactions.take(_maxRows))
                    TransactionTile(
                      transaction: tx,
                      category: tx.categoryId == null
                          ? null
                          : state.categoriesById[tx.categoryId],
                      account: state.accountsById[tx.accountId],
                      counterAccount: tx.counterAccountId == null
                          ? null
                          : state.accountsById[tx.counterAccountId],
                      onTap: () => _editEntry(context, tx),
                    ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _refreshAll(BuildContext context) {
    return Future.wait([
      context.read<DashboardCubit>().refresh(),
      context.read<ActivityCubit>().refresh(),
    ]);
  }

  Future<void> _addAccount(BuildContext context) async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const AccountFormScreen(),
      ),
    );
    if (created == true && context.mounted) await _refreshAll(context);
  }

  Future<void> _openAccounts(BuildContext context) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AccountsScreen()));
    if (context.mounted) await _refreshAll(context);
  }

  Future<void> _openDetail(
    BuildContext context,
    AccountWithBalance entry,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AccountDetailScreen(initial: entry)),
    );
    if (context.mounted) await _refreshAll(context);
  }

  Future<void> _editEntry(BuildContext context, MoneyTransaction tx) async {
    final changed = await showTransactionSheet(context, existing: tx);
    if (changed == true && context.mounted) await _refreshAll(context);
  }
}

/// One due recurring rule: what it is, when it was due, and the one-tap
/// confirm (with a quieter skip beside it).
class _DueRecurringRow extends StatefulWidget {
  const _DueRecurringRow({required this.rule, this.account});

  final RecurringRule rule;
  final Account? account;

  @override
  State<_DueRecurringRow> createState() => _DueRecurringRowState();
}

class _DueRecurringRowState extends State<_DueRecurringRow> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final rule = widget.rule;
    final account = widget.account;
    final foreign =
        rule.foreignCurrency != null && rule.foreignAmountMinor != null;
    final income = rule.type == TransactionType.income;

    return LedgerRow(
      leading: LedgerAvatar(
        icon: Icons.autorenew,
        background: income
            ? scheme.tertiaryContainer
            : scheme.surfaceContainerHighest,
        foreground: income
            ? scheme.onTertiaryContainer
            : scheme.onSurfaceVariant,
      ),
      title: rule.description,
      meta: [
        if (account != null) account.name,
        Dates.shortDate(rule.nextDueDate),
      ].join(' · '),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (foreign)
                MoneyText(
                  rule.foreignAmountMinor!,
                  rule.foreignCurrency!,
                  type: rule.type,
                )
              else
                MoneyText(
                  rule.amountMinor,
                  account?.currency ?? '',
                  type: rule.type,
                ),
              if (foreign)
                Text(
                  AppStrings.foreignPriceReferenceTag,
                  style: text.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(width: PerchSpace.xs),
          ...[
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: AppStrings.skipAction,
              // Busy: both actions rest disabled (no spinners).
              onPressed: _busy ? null : () => _act(confirm: false),
            ),
            IconButton(
              icon: Icon(Icons.check, color: _busy ? null : scheme.primary),
              tooltip: AppStrings.confirmAction,
              onPressed: _busy ? null : () => _act(confirm: true),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _act({required bool confirm}) async {
    final rule = widget.rule;
    int? amountOverride;
    // Foreign-priced rules never post the stale stored amount blind: the
    // user types in what was actually charged before this goes through.
    if (confirm && rule.foreignCurrency != null) {
      final account = widget.account;
      if (account == null) return;
      amountOverride = await _showForeignConfirmSheet(
        context,
        rule: rule,
        account: account,
      );
      if (amountOverride == null) return; // Cancelled.
      if (!mounted) return;
    }
    final cubit = context.read<DashboardCubit>();
    final activity = context.read<ActivityCubit>();
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    final error = confirm
        ? await cubit.confirmRecurring(rule.id!, amountMinor: amountOverride)
        : await cubit.skipRecurring(rule.id!);
    if (confirm && error == null) await activity.refresh();
    if (mounted) setState(() => _busy = false);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          error ??
              (confirm
                  ? AppStrings.confirmedMessage
                  : AppStrings.skippedMessage),
        ),
      ),
    );
  }
}

/// Opens the confirm-time amount editor for a foreign-priced rule: pre-
/// fills today's converted estimate, but the user always types in the
/// exact local-currency amount before it posts. Resolves to the entered
/// amount, or null when cancelled. A dialog from 840dp, a bottom sheet on
/// phones — same responsive split as [showTransactionSheet].
Future<int?> _showForeignConfirmSheet(
  BuildContext context, {
  required RecurringRule rule,
  required Account account,
}) async {
  final store = context.read<LocalStore>();
  var estimate = rule.amountMinor;
  var rateMissing = false;
  try {
    final converter = await store.converter();
    estimate = store.guard(
      () => converter.convert(
        rule.foreignAmountMinor!,
        from: rule.foreignCurrency!,
        to: account.currency,
      ),
    );
  } catch (_) {
    rateMissing = true;
  }
  if (!context.mounted) return null;

  Widget sheet(BuildContext _) => _ForeignConfirmSheet(
    rule: rule,
    account: account,
    initialEstimate: estimate,
    rateMissing: rateMissing,
  );

  return showPerchSheet<int>(
    context,
    builder: sheet,
  );
}

class _ForeignConfirmSheet extends StatefulWidget {
  const _ForeignConfirmSheet({
    required this.rule,
    required this.account,
    required this.initialEstimate,
    required this.rateMissing,
  });

  final RecurringRule rule;
  final Account account;
  final int initialEstimate;
  final bool rateMissing;

  @override
  State<_ForeignConfirmSheet> createState() => _ForeignConfirmSheetState();
}

class _ForeignConfirmSheetState extends State<_ForeignConfirmSheet> {
  late final TextEditingController _amount;
  String? _error;

  @override
  void initState() {
    super.initState();
    _amount = TextEditingController(
      text: widget.rateMissing
          ? ''
          : (widget.initialEstimate / 100).toStringAsFixed(2),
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
    final rule = widget.rule;
    final reference = Money.format(
      rule.foreignAmountMinor!,
      rule.foreignCurrency!,
    );
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          8,
          24,
          24 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.foreignConfirmTitle,
              style: text.labelLarge?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(rule.description, style: text.titleLarge),
            const SizedBox(height: 16),
            Text(
              AppStrings.foreignConfirmMessage(reference),
              style: text.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _amount,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: AppStrings.amountLabel,
                prefixText: '${Money.symbol(widget.account.currency)} ',
                error: FieldError.of(_error),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.rateMissing
                  ? AppStrings.foreignConfirmRateMissing
                  : AppStrings.foreignConfirmEstimateNote,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(AppStrings.cancel),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _submit,
                    child: const Text(AppStrings.confirmAction),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    final amount = Money.parse(_amount.text);
    if (amount == null || amount <= 0) {
      setState(() => _error = AppStrings.amountInvalid);
      return;
    }
    Navigator.of(context).pop(amount);
  }
}

/// Account summary row: colored avatar, name, currency, balance, and base
/// currency equivalent when applicable.
class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.entry,
    required this.baseCurrency,
    required this.onTap,
  });

  final AccountWithBalance entry;
  final String baseCurrency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final account = entry.account;
    final family = AppColors.accountColor(context, account.colorIndex);
    final scheme = Theme.of(context).colorScheme;
    return LedgerRow(
      onTap: onTap,
      leading: LedgerAvatar(
        icon: AppIcons.of(account.iconId),
        background: family.colorContainer,
        foreground: family.onColorContainer,
      ),
      title: account.name,
      meta: account.currency,
      trailing: MoneyText(entry.balanceMinor, account.currency),
      subTrailing: account.currency == baseCurrency
          ? null
          : Text(
              '≈ ${formatMoneyIn(context, entry.balanceBaseMinor, baseCurrency)}',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
    );
  }
}

/// Over-budget indicator combining warning icon and error-colored text.
class _OverText extends StatelessWidget {
  const _OverText(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.warning_amber_rounded, size: 18, color: scheme.error),
        const SizedBox(width: PerchSpace.xs),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: scheme.error,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
