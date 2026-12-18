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
import '../../../core/utils/money.dart';
import '../../../core/widgets/money_text.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../domain/project_repository.dart';
import 'cubit/plan_detail_cubit.dart';
import 'plan_form_screen.dart';
import 'widgets/plan_widgets.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/ledger_row.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/adaptive_sheet.dart';
import '../../../core/widgets/perch_choice_chip.dart';

/// One plan: big progress ring, saved/target with the pace line, an "Add
/// money" action, and the contribution history.
class PlanDetailScreen extends StatelessWidget {
  const PlanDetailScreen({
    super.key,
    required this.initial,
    this.onClosed,
    this.onChanged,
  });

  /// Snapshot from the list; the screen refreshes its own copy.
  final ProjectWithProgress initial;

  /// Set when shown in a list-detail pane; called instead of popping
  /// the route when the plan is deleted.
  final VoidCallback? onClosed;

  /// Set when shown in a pane: called when the plan changes, so the list
  /// beside it can refresh.
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return BlocProvider(
      create: (c) => PlanDetailCubit(
        c.read<ProjectRepository>(),
        initial.project.id!,
      )..load(),
      child: BlocListener<PlanDetailCubit, PlanDetailState>(
        listenWhen: (previous, current) =>
            onChanged != null &&
            previous is PlanDetailLoaded &&
            current is PlanDetailLoaded &&
            previous != current,
        listener: (_, _) => onChanged?.call(),
        child: _PlanDetailView(initial: initial, onClosed: onClosed),
      ),
    );
  }
}

class _PlanDetailView extends StatelessWidget {
  const _PlanDetailView({required this.initial, this.onClosed});

  final ProjectWithProgress initial;
  final VoidCallback? onClosed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<PlanDetailCubit>();
    final state = cubit.state;
    final loaded = state is PlanDetailLoaded ? state : null;
    final plan = loaded?.plan ?? initial;
    final settingsState = context.watch<SettingsCubit>().state;
    final baseCurrency = settingsState is SettingsLoaded
        ? (settingsState.settings?.baseCurrency ?? 'HNL')
        : 'HNL';

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        // In a pane there's nothing to go back to.
        automaticallyImplyLeading: onClosed == null,
        title: Text(plan.project.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.edit,
            onPressed: () => _edit(context, plan.project),
          ),
        ],
      ),
      body: switch (state) {
        PlanDetailError(:final failure) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(failure.localize(l10n), textAlign: TextAlign.center),
              const SizedBox(height: PerchSpace.lg),
              OutlinedButton(onPressed: cubit.load, child: Text(l10n.retry)),
            ],
          ),
        ),
        _ => _body(context, loaded, plan, baseCurrency),
      },
    );
  }

  Widget _body(
    BuildContext context,
    PlanDetailLoaded? loaded,
    ProjectWithProgress plan,
    String baseCurrency,
  ) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final reached = plan.savedMinor >= plan.project.targetAmountMinor;
    final note = plan.project.note;

    final margin = PerchSpace.marginOf(context);
    final muted = text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: PerchLayout.listMaxWidth),
        child: RefreshIndicator(
          onRefresh: syncedRefresh(
            context,
            () => context.read<PlanDetailCubit>().refresh(),
          ),
          child: ListView(
            padding: const EdgeInsets.only(
              top: PerchSpace.lg,
              bottom: PerchSpace.fabClearance,
            ),
            children: [
              // Plain display total alongside the progress ring.
              Padding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MoneyText(
                            plan.savedMinor,
                            baseCurrency,
                            style: text.displaySmall,
                          ),
                          const SizedBox(height: PerchSpace.xs),
                          Text(
                            l10n.ofTotal(
                              formatMoneyIn(
                                context,
                                plan.project.targetAmountMinor,
                                baseCurrency,
                              ),
                            ),
                            style: muted,
                          ),
                          Text(
                            planPaceLine(context, plan, baseCurrency),
                            style: text.bodyMedium?.copyWith(
                              color: reached
                                  ? scheme.tertiary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: PerchSpace.lg),
                    PlanRing(plan: plan),
                  ],
                ),
              ),
              if (note != null)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    margin,
                    PerchSpace.md,
                    margin,
                    0,
                  ),
                  child: Text(note, style: muted),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  margin,
                  PerchSpace.xl,
                  margin,
                  0,
                ),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: PrimaryButton(
                    onPressed: () => _addMoney(context, baseCurrency),
                    icon: const Icon(Icons.add),
                    child: Text(l10n.addContribution),
                  ),
                ),
              ),
              SectionHeader(l10n.contributionsHeader),
              if (loaded == null)
                const SkeletonRows(count: 3)
              else if (loaded.contributions.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: margin),
                  child: Text(l10n.noContributions, style: muted),
                )
              else
                for (final contribution in loaded.contributions)
                  LedgerRow(
                    title: Dates.shortDate(context, contribution.date),
                    meta: contribution.note,
                    trailing: MoneyText(
                      contribution.amountMinor,
                      baseCurrency,
                      type: TransactionType.income,
                    ),
                    onTap: () => _confirmRemove(context, contribution),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, Project project) async {
    final cubit = context.read<PlanDetailCubit>();
    final navigator = Navigator.of(context);
    final changed = await navigator.push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PlanFormScreen(existing: project),
      ),
    );
    if (changed != true) return;
    await cubit.refresh();
    final state = cubit.state;
    if (state is PlanDetailLoaded && state.plan == null) {
      // Deleted from the form: clear the pane, or leave the route.
      final onClosed = this.onClosed;
      onClosed != null ? onClosed() : navigator.pop();
    }
  }

  Future<void> _addMoney(BuildContext context, String baseCurrency) async {
    final cubit = context.read<PlanDetailCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final message = await showPerchSheet<String>(
      context,
      builder: (_) => _ContributionSheet(
        cubit: cubit,
        baseCurrency: baseCurrency,
      ),
    );
    if (message != null) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _confirmRemove(
    BuildContext context,
    ProjectContribution contribution,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<PlanDetailCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteContributionTitle),
        content: Text(l10n.deleteContributionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.deleteContributionAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final failure = await cubit.deleteContribution(contribution.id!);
    messenger.showSnackBar(
      SnackBar(
        content: Text(failure?.localize(l10n) ?? l10n.contributionDeleted),
      ),
    );
  }
}

/// Amount + date + note for one contribution. Pops with the snackbar
/// message on success; errors show inline.
class _ContributionSheet extends StatefulWidget {
  const _ContributionSheet({required this.cubit, required this.baseCurrency});

  final PlanDetailCubit cubit;
  final String baseCurrency;

  @override
  State<_ContributionSheet> createState() => _ContributionSheetState();
}

class _ContributionSheetState extends State<_ContributionSheet> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  late DateTime _date;
  String? _error;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _date = DateTime.utc(now.year, now.month, now.day);
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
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
              Text(l10n.addContribution, style: text.titleLarge),
              const SizedBox(height: PerchSpace.xl),
              TextField(
                controller: _amount,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.amountLabel,
                  prefixText: '${Money.symbol(widget.baseCurrency)} ',
                  error: FieldError.of(_error),
                ),
              ),
              const SizedBox(height: PerchSpace.lg),
              _dateChips(context),
              const SizedBox(height: PerchSpace.lg),
              TextField(
                controller: _note,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.noteLabel,
                  hintText: l10n.noteHint,
                ),
              ),
              const SizedBox(height: PerchSpace.xl),
              PrimaryButton(
                expand: true,
                onPressed: _submitting ? null : _save,
                child: Text(l10n.addContribution),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dateChips(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final isCustom = _date != today && _date != yesterday;
    return Wrap(
      spacing: PerchSpace.sm,
      runSpacing: PerchSpace.sm,
      children: [
        ChoiceChip(
          label: Text(l10n.today),
          selected: _date == today,
          onSelected: (_) => setState(() => _date = today),
        ),
        ChoiceChip(
          label: Text(l10n.yesterday),
          selected: _date == yesterday,
          onSelected: (_) => setState(() => _date = yesterday),
        ),
        PerchChoiceChip(
          icon: Icons.calendar_today_outlined,
          label: Text(
            isCustom ? Dates.shortDate(context, _date) : l10n.pickDate,
          ),
          selected: isCustom,
          onSelected: (_) => _pickDate(context),
        ),
      ],
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_date.year, _date.month, _date.day),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 366)),
    );
    if (picked != null) {
      setState(
        () => _date = DateTime.utc(picked.year, picked.month, picked.day),
      );
    }
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final amount = Money.parse(_amount.text);
    if (amount == null || amount <= 0) {
      setState(() => _error = l10n.amountInvalid);
      return;
    }
    setState(() {
      _error = null;
      _submitting = true;
    });
    final note = _note.text.trim();
    final failure = await widget.cubit.addContribution(
      amountMinor: amount,
      date: _date,
      note: note.isEmpty ? null : note,
    );
    if (!mounted) return;
    if (failure != null) {
      setState(() {
        _error = failure.localize(l10n);
        _submitting = false;
      });
      return;
    }
    Navigator.of(context).pop(l10n.contributionSaved);
  }
}
