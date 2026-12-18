import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/l10n/l10n.dart';
import '../../../core/privacy/privacy_cubit.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/utils/dates.dart';
import '../../../core/widgets/money_text.dart';
import '../../categories/domain/category_repository.dart';
import '../../settings/domain/settings_repository.dart';
import '../../transactions/domain/transaction_repository.dart';
import '../../transactions/presentation/cubit/activity_cubit.dart';
import '../../transactions/presentation/cubit/activity_state.dart';
import '../../transactions/presentation/transaction_sheet.dart';
import '../../transactions/presentation/widgets/month_pager.dart';
import '../../transactions/presentation/widgets/month_summary.dart';
import '../../transactions/presentation/widgets/transaction_day_list.dart';
import '../domain/account_repository.dart';
import 'account_form_screen.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/empty_state.dart';
import 'widgets/account_labels.dart';
import '../../../core/widgets/perch_skeleton.dart';

/// One account's ledger: balance headline, opening line, then its entries
/// month by month — the same pager and day groups as Activity, pinned to
/// this account (incoming transfers included).
class AccountDetailScreen extends StatelessWidget {
  const AccountDetailScreen({
    super.key,
    required this.initial,
    this.onClosed,
    this.onChanged,
  });

  /// Snapshot from the list; the screen refreshes its own copy.
  final AccountWithBalance initial;

  /// Set when shown in a list-detail pane; called instead of popping
  /// the route when the account is deleted.
  final VoidCallback? onClosed;

  /// Set when shown in a pane: called when its numbers change, so the list
  /// beside it can refresh.
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => ActivityCubit(
        c.read<TransactionRepository>(),
        c.read<AccountRepository>(),
        c.read<CategoryRepository>(),
        c.read<SettingsRepository>(),
        fixedAccountId: initial.account.id,
      )..load(),
      child: BlocListener<ActivityCubit, ActivityState>(
        listenWhen: (previous, current) =>
            onChanged != null &&
            previous is ActivityLoaded &&
            current is ActivityLoaded &&
            previous != current,
        listener: (_, _) => onChanged?.call(),
        child: _AccountDetailView(initial: initial, onClosed: onClosed),
      ),
    );
  }
}

class _AccountDetailView extends StatelessWidget {
  const _AccountDetailView({required this.initial, this.onClosed});

  final AccountWithBalance initial;
  final VoidCallback? onClosed;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ActivityCubit>();
    final state = cubit.state;
    final loaded = state is ActivityLoaded ? state : null;

    // The freshest copy of this account we have: refreshed when entries
    // change, gone when the account was deleted from the edit form.
    final current =
        loaded?.accounts
            .where((a) => a.account.id == initial.account.id)
            .firstOrNull ??
        initial;

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        // In a pane there's nothing to go back to.
        automaticallyImplyLeading: onClosed == null,
        title: Text(current.account.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: context.l10n.edit,
            onPressed: () => _edit(context, current),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PerchLayout.listMaxWidth,
          ),
          child: switch (state) {
            ActivityError(:final failure) => _error(
              context,
              failure.localize(context.l10n),
            ),
            _ => _ledger(context, loaded, current),
          },
        ),
      ),
    );
  }

  Widget _error(BuildContext context, String message) {
    final l10n = context.l10n;
    return EmptyState(
      icon: Icons.cloud_off_outlined,
      title: l10n.bootstrapErrorTitle,
      message: message,
      action: OutlinedButton(
        onPressed: context.read<ActivityCubit>().load,
        child: Text(l10n.retry),
      ),
    );
  }

  Widget _ledger(
    BuildContext context,
    ActivityLoaded? loaded,
    AccountWithBalance current,
  ) {
    final cubit = context.read<ActivityCubit>();
    final header = _Header(
      entry: current,
      baseCurrency: loaded?.baseCurrency ?? 'HNL',
      pager: loaded == null
          ? null
          : MonthPager(
              year: loaded.year,
              month: loaded.month,
              onPrevious: cubit.previousMonth,
              onNext: cubit.nextMonth,
            ),
      summary: loaded == null ? null : MonthSummary(state: loaded),
    );

    if (loaded == null) {
      return ListView(
        children: [
          header,
          const SkeletonRows(),
        ],
      );
    }
    return RefreshIndicator(
      onRefresh: syncedRefresh(context, cubit.refresh),
      child: loaded.activity.transactions.isEmpty
          ? ListView(
              children: [
                header,
                Padding(
                  padding: const EdgeInsets.all(PerchSpace.xxl),
                  child: Text(
                    context.l10n.activityEmptyMessage,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            )
          : TransactionDayList(
              state: loaded,
              header: header,
              onEntryTap: (tx) => _editEntry(context, tx),
            ),
    );
  }

  Future<void> _edit(BuildContext context, AccountWithBalance current) async {
    final cubit = context.read<ActivityCubit>();
    final navigator = Navigator.of(context);
    final changed = await navigator.push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => AccountFormScreen(existing: current),
      ),
    );
    if (changed != true) return;
    await cubit.refresh();
    final state = cubit.state;
    final stillExists =
        state is ActivityLoaded &&
        state.accounts.any((a) => a.account.id == initial.account.id);
    if (!stillExists) {
      // Deleted from the form: clear the pane, or leave the route.
      final onClosed = this.onClosed;
      onClosed != null ? onClosed() : navigator.pop(true);
    }
  }

  Future<void> _editEntry(BuildContext context, MoneyTransaction tx) async {
    final cubit = context.read<ActivityCubit>();
    final changed = await showTransactionSheet(context, existing: tx);
    if (changed == true) await cubit.refresh();
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.entry,
    required this.baseCurrency,
    this.pager,
    this.summary,
  });

  final AccountWithBalance entry;
  final String baseCurrency;
  final Widget? pager;
  final Widget? summary;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final account = entry.account;
    final margin = PerchSpace.marginOf(context);
    final muted = text.bodySmall?.copyWith(color: scheme.onSurfaceVariant);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Plain display balance without a hero container.
        Padding(
          padding: EdgeInsets.fromLTRB(margin, PerchSpace.lg, margin, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MoneyText(
                entry.balanceMinor,
                account.currency,
                style: text.displaySmall,
              ),
              if (account.currency != baseCurrency)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '≈ ',
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    MoneyText(
                      entry.balanceBaseMinor,
                      baseCurrency,
                      muted: true,
                      style: text.bodyMedium,
                    ),
                  ],
                ),
              const SizedBox(height: PerchSpace.xs),
              Text(
                [
                  accountTypeLabel(context.l10n, account.type),
                  account.currency,
                  context.l10n.startedAt(
                    formatMoneyIn(
                      context,
                      account.openingBalanceMinor,
                      account.currency,
                    ),
                    Dates.shortDate(context, account.openingDate),
                  ),
                ].join(' · '),
                style: muted,
              ),
            ],
          ),
        ),
        const SizedBox(height: PerchSpace.lg),
        if (pager != null) Center(child: pager),
        ?summary,
        const Divider(height: PerchStroke.hairline),
      ],
    );
  }
}
