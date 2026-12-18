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
import '../../../core/navigation/app_drawer.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../domain/project_repository.dart';
import 'cubit/plans_cubit.dart';
import 'cubit/plans_state.dart';
import 'plan_detail_screen.dart';
import 'plan_form_screen.dart';
import 'widgets/plan_widgets.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/hero_block.dart';
import '../../../core/widgets/list_detail.dart';
import '../../../core/widgets/money_text.dart';
import '../../../core/widgets/progress_row.dart';
import '../../../core/widgets/perch_skeleton.dart';

/// Plans tab: total saved across plans as the hero, followed by one
/// progress row per plan with its ring, saved total, and monthly pace.
class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => PlansCubit(c.read<ProjectRepository>())..load(),
      child: const _PlansView(),
    );
  }
}

class _PlansView extends StatefulWidget {
  const _PlansView();

  @override
  State<_PlansView> createState() => _PlansViewState();
}

class _PlansViewState extends State<_PlansView> {
  /// The plan open in the detail pane on expanded widths (UI state only).
  UuidValue? _selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<PlansCubit>();
    final state = cubit.state;
    final settingsState = context.watch<SettingsCubit>().state;
    final baseCurrency = settingsState is SettingsLoaded
        ? (settingsState.settings?.baseCurrency ?? 'HNL')
        : 'HNL';

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        leading: const ShellMenuButton(),
        title: Text(l10n.plansTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.addPlan,
            onPressed: () => _addPlan(context),
          ),
        ],
      ),
      body: switch (state) {
        PlansLoading() => const PageSkeleton(
          hero: true,
          progress: true,
          rows: 4,
        ),
        PlansError(:final failure) => EmptyState(
          icon: Icons.cloud_off_outlined,
          title: l10n.bootstrapErrorTitle,
          message: failure.localize(l10n),
          action: OutlinedButton(
            onPressed: cubit.load,
            child: Text(l10n.retry),
          ),
        ),
        final PlansLoaded loaded when PerchLayout.isExpanded(context) =>
          _listDetail(context, cubit, loaded, baseCurrency),
        final PlansLoaded loaded => _PlansBody(
          state: loaded,
          baseCurrency: baseCurrency,
        ),
      },
    );
  }

  Future<void> _addPlan(BuildContext context) async {
    final cubit = context.read<PlansCubit>();
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const PlanFormScreen(),
      ),
    );
    if (created == true) await cubit.refresh();
  }

  /// Expanded list-detail view: plans on the left, selected plan beside them.
  Widget _listDetail(
    BuildContext context,
    PlansCubit cubit,
    PlansLoaded loaded,
    String baseCurrency,
  ) {
    final l10n = context.l10n;
    final selected = loaded.plans
        .where((p) => p.project.id == _selectedId)
        .firstOrNull;
    return ListDetailLayout(
      list: _PlansBody(
        state: loaded,
        baseCurrency: baseCurrency,
        selectedId: selected?.project.id,
        onSelect: (plan) => setState(() => _selectedId = plan.project.id),
      ),
      detail: selected == null
          ? null
          : PlanDetailScreen(
              key: ValueKey(selected.project.id),
              initial: selected,
              onClosed: () => setState(() => _selectedId = null),
              onChanged: cubit.refresh,
            ),
      placeholder: EmptyState(
        icon: Icons.flag_outlined,
        title: l10n.plansPickTitle,
        message: l10n.plansPickMessage,
      ),
    );
  }
}

class _PlansBody extends StatelessWidget {
  const _PlansBody({
    required this.state,
    required this.baseCurrency,
    this.selectedId,
    this.onSelect,
  });

  final PlansLoaded state;
  final String baseCurrency;

  /// List-detail mode: the open plan, and how a tap opens one in the pane.
  final UuidValue? selectedId;
  final ValueChanged<ProjectWithProgress>? onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final active = state.active;
    final archived = state.archived;
    final margin = PerchSpace.marginOf(context);

    if (state.plans.isEmpty) {
      return EmptyState(
        art: PerchArt.farBranch,
        title: l10n.plansEmptyTitle,
        message: l10n.plansEmptyMessage,
        action: FilledButton.icon(
          onPressed: () => _addPlan(context),
          icon: const Icon(Icons.add),
          label: Text(l10n.addPlan),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: syncedRefresh(
        context,
        () => context.read<PlansCubit>().refresh(),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PerchLayout.listMaxWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.only(bottom: PerchSpace.fabClearance),
            children: [
              if (active.isNotEmpty)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    margin,
                    PerchSpace.lg,
                    margin,
                    PerchSpace.sm,
                  ),
                  child: HeroBlock(
                    label: l10n.plansSavedSoFar,
                    value: MoneyText(
                      state.activeSavedMinor,
                      baseCurrency,
                      style: text.displaySmall,
                      color: scheme.onPrimaryContainer,
                    ),
                    supporting: Text(
                      l10n.ofTotal(
                        formatMoneyIn(
                          context,
                          state.activeTargetMinor,
                          baseCurrency,
                        ),
                      ),
                    ),
                  ),
                ),
              for (final plan in active) _planRow(context, plan),
              if (archived.isNotEmpty) ...[
                const SizedBox(height: PerchSpace.xl),
                ExpansionTile(
                  title: Text(
                    l10n.archivedSection,
                    style: text.labelLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  initiallyExpanded: false,
                  children: [
                    for (final plan in archived) _planRow(context, plan),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// One plan as a progress row: ring, saved so far, target and pace.
  Widget _planRow(BuildContext context, ProjectWithProgress plan) =>
      ProgressRow(
        onTap: () => _openDetail(context, plan),
        selected: plan.project.id == selectedId,
        leading: PlanRing(plan: plan, size: PerchSpace.avatar),
        title: plan.project.name,
        status: formatMoneyIn(context, plan.savedMinor, baseCurrency),
        caption: [
          context.l10n.ofTotal(
            formatMoneyIn(
              context,
              plan.project.targetAmountMinor,
              baseCurrency,
            ),
          ),
          planPaceLine(context, plan, baseCurrency),
        ].join(' · '),
      );

  Future<void> _addPlan(BuildContext context) async {
    final cubit = context.read<PlansCubit>();
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const PlanFormScreen(),
      ),
    );
    if (created == true) await cubit.refresh();
  }

  Future<void> _openDetail(
    BuildContext context,
    ProjectWithProgress plan,
  ) async {
    final onSelect = this.onSelect;
    if (onSelect != null) return onSelect(plan);
    final cubit = context.read<PlansCubit>();
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PlanDetailScreen(initial: plan)),
    );
    await cubit.refresh();
  }
}
