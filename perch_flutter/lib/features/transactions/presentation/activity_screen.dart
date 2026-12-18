import 'dart:async';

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
import '../../../core/navigation/app_drawer.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/perch_illustration.dart';
import 'cubit/activity_cubit.dart';
import 'cubit/activity_state.dart';
import 'transaction_sheet.dart';
import 'widgets/month_pager.dart';
import 'widgets/month_summary.dart';
import 'widgets/transaction_day_list.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/widgets/adaptive_sheet.dart';

/// The Activity tab: monthly transaction ledger with search and filters.
/// Expects an [ActivityCubit] above it (provided by the app shell so the
/// global FAB can refresh the ledger too).
class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;
  bool _searchOpen = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<ActivityCubit>();
    final state = cubit.state;
    final now = DateTime.now();
    final onCurrentMonth = state.year == now.year && state.month == now.month;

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
          IconButton(
            icon: Icon(_searchOpen ? Icons.search_off : Icons.search),
            tooltip: _searchOpen ? l10n.clearSearch : l10n.searchNotes,
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: switch (state) {
        ActivityLoading() => const PageSkeleton(summary: true, rows: 8),
        ActivityError(:final failure) => EmptyState(
          icon: Icons.cloud_off_outlined,
          title: l10n.bootstrapErrorTitle,
          message: failure.localize(l10n),
          action: OutlinedButton(
            onPressed: cubit.load,
            child: Text(l10n.retry),
          ),
        ),
        final ActivityLoaded loaded => _loadedBody(context, loaded),
      },
    );
  }

  Widget _loadedBody(BuildContext context, ActivityLoaded state) {
    return Column(
      children: [
        if (_searchOpen) _searchField(context),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: PerchLayout.listMaxWidth,
              ),
              child: Column(
                children: [
                  MonthSummary(state: state),
                  const Divider(height: PerchStroke.hairline),
                  _FilterRow(state: state),
                  Expanded(
                    child: Skeletonizer(
                      // Paging with stale data on screen: skeleton it in place.
                      enabled: state.refreshing,
                      child: AnimatedSwitcher(
                        duration: PerchMotion.of(context, PerchMotion.short),
                        switchInCurve: PerchMotion.standard,
                        switchOutCurve: PerchMotion.standard,
                        child: KeyedSubtree(
                          key: ValueKey(
                            '${state.year}-${state.month}-${state.filters}',
                          ),
                          child: state.activity.transactions.isEmpty
                              ? _emptyMonth(context, state)
                              : RefreshIndicator(
                                  onRefresh: syncedRefresh(
                                    context,
                                    () =>
                                        context.read<ActivityCubit>().refresh(),
                                  ),
                                  child: TransactionDayList(
                                    state: state,
                                    onEntryTap: (tx) => _editEntry(context, tx),
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _searchField(BuildContext context) {
    final l10n = context.l10n;
    final margin = PerchSpace.marginOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(margin, PerchSpace.sm, margin, 0),
      child: TextField(
        controller: _searchController,
        autofocus: true,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: l10n.searchNotes,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l10n.clearSearch,
                  onPressed: () {
                    _searchController.clear();
                    context.read<ActivityCubit>().setSearch(null);
                    setState(() {});
                  },
                ),
        ),
        onChanged: (value) {
          setState(() {}); // Keeps the clear button in sync.
          _debounce?.cancel();
          _debounce = Timer(const Duration(milliseconds: 350), () {
            if (mounted) context.read<ActivityCubit>().setSearch(value);
          });
        },
        onSubmitted: (value) => context.read<ActivityCubit>().setSearch(value),
      ),
    );
  }

  Widget _emptyMonth(BuildContext context, ActivityLoaded state) {
    final l10n = context.l10n;
    if (state.filters.isActive) {
      return EmptyState(
        icon: Icons.filter_alt_off_outlined,
        title: l10n.activityFilteredEmptyTitle,
        message: l10n.activityFilteredEmptyMessage,
        action: OutlinedButton(
          onPressed: () {
            _searchController.clear();
            context.read<ActivityCubit>().clearFilters();
          },
          child: Text(l10n.clearFilters),
        ),
      );
    }
    return EmptyState(
      art: PerchArt.freshMonth,
      title: l10n.activityEmptyTitle,
      message: l10n.activityEmptyMessage,
      action: FilledButton.icon(
        onPressed: () => _addEntry(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.addTransaction),
      ),
    );
  }

  void _toggleSearch() {
    setState(() => _searchOpen = !_searchOpen);
    if (!_searchOpen) {
      _searchController.clear();
      context.read<ActivityCubit>().setSearch(null);
    }
  }

  Future<void> _addEntry(BuildContext context) async {
    final changed = await showTransactionSheet(context);
    if (changed == true && context.mounted) {
      context.read<ActivityCubit>().refresh();
    }
  }

  Future<void> _editEntry(BuildContext context, MoneyTransaction tx) async {
    final changed = await showTransactionSheet(context, existing: tx);
    if (changed == true && context.mounted) {
      context.read<ActivityCubit>().refresh();
    }
  }
}

/// One row of filter chips: account, category, type — each opens a picker
/// sheet; active chips grow a clear (×) affordance.
class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.state});

  final ActivityLoaded state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ActivityCubit>();
    final filters = state.filters;
    final account = filters.accountId == null
        ? null
        : state.accountsById[filters.accountId];
    final category = filters.categoryId == null
        ? null
        : state.categoriesById[filters.categoryId];
    final typeLabel = switch (filters.type) {
      TransactionType.income => l10n.typeIncome,
      TransactionType.expense => l10n.typeExpense,
      TransactionType.transfer => l10n.typeTransfer,
      null => l10n.filterAllTypes,
    };

    return SizedBox(
      height: 56,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: PerchSpace.marginOf(context),
          vertical: PerchSpace.sm,
        ),
        child: Row(
          children: [
            _chip(
              context,
              label: account?.name ?? l10n.filterAllAccounts,
              active: account != null,
              onPressed: () => _pickAccount(context),
              onCleared: () => cubit.setAccountFilter(null),
            ),
            const SizedBox(width: PerchSpace.sm),
            _chip(
              context,
              label: category?.name ?? l10n.filterAllCategories,
              active: category != null,
              onPressed: () => _pickCategory(context),
              onCleared: () => cubit.setCategoryFilter(null),
            ),
            const SizedBox(width: PerchSpace.sm),
            _chip(
              context,
              label: typeLabel,
              active: filters.type != null,
              onPressed: () => _pickType(context),
              onCleared: () => cubit.setTypeFilter(null),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
    BuildContext context, {
    required String label,
    required bool active,
    required VoidCallback onPressed,
    required VoidCallback onCleared,
  }) {
    return InputChip(
      label: Text(label),
      selected: active,
      showCheckmark: false,
      onPressed: onPressed,
      onDeleted: active ? onCleared : null,
    );
  }

  Future<void> _pickAccount(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<ActivityCubit>();
    final picked = await _pick<UuidValue?>(context, [
      _Option(null, l10n.filterAllAccounts, Icons.all_inclusive),
      for (final a in state.accounts)
        _Option(
          a.account.id,
          a.account.archived
              ? '${a.account.name} · ${l10n.archivedLabel}'
              : a.account.name,
          AppIcons.of(a.account.iconId),
        ),
    ], selected: state.filters.accountId);
    if (picked != null) await cubit.setAccountFilter(picked.value);
  }

  Future<void> _pickCategory(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<ActivityCubit>();
    final picked = await _pick<UuidValue?>(context, [
      _Option(null, l10n.filterAllCategories, Icons.all_inclusive),
      for (final c in state.categories)
        _Option(c.id, c.name, AppIcons.of(c.iconId)),
    ], selected: state.filters.categoryId);
    if (picked != null) await cubit.setCategoryFilter(picked.value);
  }

  Future<void> _pickType(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<ActivityCubit>();
    final picked = await _pick<TransactionType?>(context, [
      _Option(null, l10n.filterAllTypes, Icons.all_inclusive),
      _Option(TransactionType.expense, l10n.typeExpense, Icons.north_east),
      _Option(TransactionType.income, l10n.typeIncome, Icons.south_west),
      _Option(TransactionType.transfer, l10n.typeTransfer, Icons.swap_horiz),
    ], selected: state.filters.type);
    if (picked != null) await cubit.setTypeFilter(picked.value);
  }

  /// Returns null when dismissed; a wrapper otherwise (so "All" — a null
  /// value — is distinguishable from cancel).
  Future<_Option<T>?> _pick<T>(
    BuildContext context,
    List<_Option<T>> options, {
    required T selected,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return showPerchSheet<_Option<T>>(
      context,
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 480),
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final option in options)
                ListTile(
                  leading: Icon(option.icon),
                  title: Text(option.label),
                  trailing: option.value == selected
                      ? Icon(Icons.check, color: scheme.primary)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(option),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Option<T> {
  const _Option(this.value, this.label, this.icon);

  final T value;
  final String label;
  final IconData icon;
}
