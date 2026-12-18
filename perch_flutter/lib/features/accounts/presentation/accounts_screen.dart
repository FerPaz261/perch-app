import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/l10n/l10n.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/ledger_row.dart';
import '../../../core/widgets/list_detail.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../../core/widgets/money_text.dart';
import '../../../core/widgets/section_header.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../domain/account_repository.dart';
import 'account_detail_screen.dart';
import 'account_form_screen.dart';
import 'cubit/accounts_cubit.dart';
import 'cubit/accounts_state.dart';
import '../../../core/widgets/scroll_hairline.dart';
import 'widgets/account_labels.dart';
import '../../../core/widgets/perch_skeleton.dart';

/// Lists every account grouped by type, with a net-worth headline and an
/// archived section tucked away below. Pushed as its own route.
class AccountsScreen extends StatelessWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AccountsCubit(context.read<AccountRepository>())..load(),
      child: const _AccountsView(),
    );
  }
}

class _AccountsView extends StatefulWidget {
  const _AccountsView();

  @override
  State<_AccountsView> createState() => _AccountsViewState();
}

class _AccountsViewState extends State<_AccountsView> {
  /// The account open in the detail pane on expanded widths (UI state).
  UuidValue? _selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AccountsCubit>();
    final state = context.watch<AccountsCubit>().state;
    final settingsState = context.watch<SettingsCubit>().state;
    final baseCurrency = settingsState is SettingsLoaded
        ? (settingsState.settings?.baseCurrency ?? 'HNL')
        : 'HNL';
    final showFab = state is AccountsLoaded && state.accounts.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        title: Text(l10n.accountsTitle),
      ),
      body: _AccountsBody(
        state: state,
        cubit: cubit,
        baseCurrency: baseCurrency,
        // On expanded widths, show the selected account in a side pane.
        selectedId: _selectedId,
        onSelect: PerchLayout.isExpanded(context)
            ? (item) => setState(() => _selectedId = item.account.id)
            : null,
        onClosed: () => setState(() => _selectedId = null),
      ),
      floatingActionButton: showFab
          ? FloatingActionButton.extended(
              onPressed: () => _openForm(context, cubit),
              icon: const Icon(Icons.add),
              label: Text(l10n.addAccount),
            )
          : null,
    );
  }
}

class _AccountsBody extends StatelessWidget {
  const _AccountsBody({
    required this.state,
    required this.cubit,
    required this.baseCurrency,
    required this.selectedId,
    required this.onSelect,
    required this.onClosed,
  });

  final AccountsState state;
  final AccountsCubit cubit;
  final String baseCurrency;
  final UuidValue? selectedId;

  /// Non-null in list-detail mode.
  final ValueChanged<AccountWithBalance>? onSelect;
  final VoidCallback onClosed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final current = state;
    return switch (current) {
      AccountsLoading() => const PageSkeleton(rows: 5),
      AccountsError(:final failure) => Center(
        child: EmptyState(
          icon: Icons.cloud_off_outlined,
          title: l10n.bootstrapErrorTitle,
          message: failure.localize(l10n),
          action: OutlinedButton(
            onPressed: cubit.load,
            child: Text(l10n.retry),
          ),
        ),
      ),
      AccountsLoaded(accounts: []) => Center(
        child: EmptyState(
          art: PerchArt.emptyNest,
          title: l10n.accountsEmptyTitle,
          message: l10n.accountsEmptyMessage,
          action: FilledButton.icon(
            onPressed: () => _openForm(context, cubit),
            icon: const Icon(Icons.add),
            label: Text(l10n.addAccount),
          ),
        ),
      ),
      AccountsLoaded loaded when onSelect != null => _listDetail(
        context,
        loaded,
      ),
      AccountsLoaded loaded => _AccountsList(
        state: loaded,
        baseCurrency: baseCurrency,
        onRefresh: syncedRefresh(context, cubit.refresh),
      ),
    };
  }

  Widget _listDetail(BuildContext context, AccountsLoaded loaded) {
    final l10n = context.l10n;
    final selected = loaded.accounts
        .where((a) => a.account.id == selectedId)
        .firstOrNull;
    return ListDetailLayout(
      list: _AccountsList(
        state: loaded,
        baseCurrency: baseCurrency,
        onRefresh: syncedRefresh(context, cubit.refresh),
        selectedId: selected?.account.id,
        onSelect: onSelect,
      ),
      detail: selected == null
          ? null
          : AccountDetailScreen(
              key: ValueKey(selected.account.id),
              initial: selected,
              onClosed: onClosed,
              onChanged: cubit.refresh,
            ),
      placeholder: EmptyState(
        icon: Icons.account_balance_outlined,
        title: l10n.accountsPickTitle,
        message: l10n.accountsPickMessage,
      ),
    );
  }
}

class _AccountsList extends StatelessWidget {
  const _AccountsList({
    required this.state,
    required this.baseCurrency,
    required this.onRefresh,
    this.selectedId,
    this.onSelect,
  });

  final AccountsLoaded state;
  final String baseCurrency;
  final Future<void> Function() onRefresh;
  final UuidValue? selectedId;
  final ValueChanged<AccountWithBalance>? onSelect;

  void _open(BuildContext context, AccountWithBalance item) {
    final onSelect = this.onSelect;
    onSelect != null ? onSelect(item) : _openDetail(context, item, onRefresh);
  }

  List<AccountWithBalance> _ofType(
    List<AccountWithBalance> items,
    AccountType type,
  ) => [
    for (final item in items)
      if (item.account.type == type) item,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final active = state.active;
    final archived = state.archived;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PerchLayout.listMaxWidth),
          child: ListView(
            padding: const EdgeInsets.only(
              top: PerchSpace.xl,
              bottom: PerchSpace.fabClearance,
            ),
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: PerchSpace.marginOf(context),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.acrossAllAccounts,
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    MoneyText(
                      state.totalBaseMinor,
                      baseCurrency,
                      style: textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
              for (final type in AccountType.values)
                if (_ofType(active, type).isNotEmpty) ...[
                  SectionHeader(accountTypeLabel(l10n, type)),
                  for (final item in _ofType(active, type))
                    _AccountRow(
                      item: item,
                      baseCurrency: baseCurrency,
                      onTap: () => _open(context, item),
                      selected: item.account.id == selectedId,
                    ),
                ],
              if (archived.isNotEmpty) ...[
                const SizedBox(height: 24),
                ExpansionTile(
                  title: Text(
                    l10n.archivedSection,
                    style: textTheme.labelLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  initiallyExpanded: false,
                  children: [
                    for (final item in archived)
                      _AccountRow(
                        item: item,
                        baseCurrency: baseCurrency,
                        archivedRow: true,
                        onTap: () => _open(context, item),
                        selected: item.account.id == selectedId,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.item,
    required this.baseCurrency,
    required this.onTap,
    this.archivedRow = false,
    this.selected = false,
  });

  final AccountWithBalance item;
  final String baseCurrency;
  final VoidCallback onTap;
  final bool archivedRow;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final account = item.account;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final family = AppColors.accountColor(context, account.colorIndex);
    final showConversion = account.currency != baseCurrency;

    return LedgerRow(
      onTap: onTap,
      selected: selected,
      leading: LedgerAvatar(
        icon: AppIcons.of(account.iconId),
        background: family.colorContainer,
        foreground: family.onColorContainer,
      ),
      title: account.name,
      meta: archivedRow
          ? '${account.currency} · ${context.l10n.archivedLabel}'
          : account.currency,
      trailing: MoneyText(item.balanceMinor, account.currency),
      subTrailing: showConversion
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '≈ ',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                MoneyText(
                  item.balanceBaseMinor,
                  baseCurrency,
                  style: textTheme.bodySmall,
                  muted: true,
                ),
              ],
            )
          : null,
    );
  }
}

Future<void> _openForm(BuildContext context, AccountsCubit cubit) async {
  final result = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => const AccountFormScreen(),
    ),
  );
  if (result == true) cubit.refresh();
}

Future<void> _openDetail(
  BuildContext context,
  AccountWithBalance item,
  Future<void> Function() refresh,
) async {
  await Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => AccountDetailScreen(initial: item)));
  refresh();
}
