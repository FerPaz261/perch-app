import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/l10n/l10n.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/ledger_row.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/category_repository.dart';
import 'category_sheet.dart';
import 'cubit/categories_cubit.dart';
import 'cubit/categories_state.dart';

/// Category manager reached from Settings: Expense and Income sections in
/// manual order, drag to reorder within a kind, archived categories below.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => CategoriesCubit(c.read<CategoryRepository>())..load(),
      child: const _CategoriesView(),
    );
  }
}

class _CategoriesView extends StatefulWidget {
  const _CategoriesView();

  @override
  State<_CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<_CategoriesView> {
  bool _showArchived = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<CategoriesCubit>();
    final state = cubit.state;

    return BlocListener<CategoriesCubit, CategoriesState>(
      listenWhen: (_, next) => next is CategoriesLoaded && next.reorderFailed,
      listener: (context, _) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.categoriesReorderFailed)),
      ),
      child: Scaffold(
        appBar: AppBar(
          bottom: const ScrollHairline(),
          title: Text(l10n.categoriesTitle),
        ),
        floatingActionButton: state is CategoriesLoaded
            ? FloatingActionButton.extended(
                onPressed: () => _open(context),
                icon: const Icon(Icons.add),
                label: Text(l10n.addCategory),
              )
            : null,
        body: switch (state) {
          CategoriesLoading() => const PageSkeleton(),
          CategoriesError(:final failure) => EmptyState(
            icon: Icons.cloud_off_outlined,
            title: l10n.bootstrapErrorTitle,
            message: failure.localize(l10n),
            action: OutlinedButton(
              onPressed: cubit.load,
              child: Text(l10n.retry),
            ),
          ),
          final CategoriesLoaded loaded => RefreshIndicator(
            onRefresh: syncedRefresh(context, cubit.refresh),
            child: _list(context, loaded),
          ),
        },
      ),
    );
  }

  Widget _list(BuildContext context, CategoriesLoaded loaded) {
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) {
        // Center the list at its max width without boxing it.
        final side = math.max(
          0.0,
          (constraints.maxWidth - PerchLayout.listMaxWidth) / 2,
        );
        Widget padded(Widget sliver) => SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: side),
          sliver: sliver,
        );
        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            for (final kind in const [
              CategoryKind.expense,
              CategoryKind.income,
            ]) ...[
              padded(
                SliverToBoxAdapter(
                  child: SectionHeader(
                    kind == CategoryKind.expense
                        ? l10n.expenseCategories
                        : l10n.incomeCategories,
                  ),
                ),
              ),
              padded(_kindSliver(context, kind, loaded.ofKind(kind))),
            ],
            if (loaded.archived.isNotEmpty) ...[
              padded(
                SliverToBoxAdapter(
                  child: SectionHeader(
                    l10n.archivedCategories,
                    quiet: true,
                    actionLabel: _showArchived
                        ? l10n.hideArchived
                        : l10n.showArchived,
                    onAction: () =>
                        setState(() => _showArchived = !_showArchived),
                  ),
                ),
              ),
              if (_showArchived)
                padded(
                  SliverList.list(
                    children: [
                      for (final c in loaded.archived)
                        _CategoryRow(
                          category: c,
                          meta: l10n.categoryArchivedMeta,
                          onTap: () => _open(context, existing: c),
                        ),
                    ],
                  ),
                ),
            ],
            // Room for the FAB.
            const SliverToBoxAdapter(child: SizedBox(height: 96)),
          ],
        );
      },
    );
  }

  Widget _kindSliver(
    BuildContext context,
    CategoryKind kind,
    List<Category> categories,
  ) {
    final l10n = context.l10n;
    if (categories.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: PerchSpace.marginOf(context),
          ),
          child: Text(
            l10n.noCategoriesOfKind,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return SliverReorderableList(
      itemCount: categories.length,
      onReorderItem: (from, to) =>
          context.read<CategoriesCubit>().reorder(kind, from, to),
      // Flat dragged tile: tonal surface lift without drop shadow.
      proxyDecorator: (child, _, _) =>
          Material(color: scheme.surfaceContainerHigh, child: child),
      itemBuilder: (context, index) {
        final c = categories[index];
        return Material(
          key: ValueKey(c.id),
          type: MaterialType.transparency,
          child: _CategoryRow(
            category: c,
            onTap: () => _open(context, existing: c),
            trailing: ReorderableDragStartListener(
              index: index,
              child: Tooltip(
                message: l10n.reorderHandle,
                child: Icon(
                  Icons.drag_handle,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _open(BuildContext context, {Category? existing}) async {
    final cubit = context.read<CategoriesCubit>();
    await showCategorySheet(context, existing: existing);
    await cubit.refresh();
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({
    required this.category,
    required this.onTap,
    this.meta,
    this.trailing,
  });

  final Category category;
  final VoidCallback onTap;
  final String? meta;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final income = category.kind == CategoryKind.income;
    return LedgerRow(
      onTap: onTap,
      leading: LedgerAvatar(
        icon: AppIcons.of(category.iconId),
        background: income
            ? scheme.tertiaryContainer
            : scheme.surfaceContainerHighest,
        foreground: income
            ? scheme.onTertiaryContainer
            : scheme.onSurfaceVariant,
      ),
      title: category.name,
      meta: meta,
      trailing: trailing,
    );
  }
}
