import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/adaptive_sheet.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/primary_button.dart';
import '../domain/category_repository.dart';
import 'cubit/category_form_cubit.dart';

/// Opens the create/edit category form (bottom sheet on compact widths,
/// dialog from 840dp). A new category starts as [kind]; an existing one
/// keeps its kind. Resolves to the saved category (or merge target), or null
/// when dismissed without saving.
Future<Category?> showCategorySheet(
  BuildContext context, {
  Category? existing,
  CategoryKind kind = CategoryKind.expense,
}) {
  return showPerchSheet<Category>(
    context,
    builder: (_) => BlocProvider(
      create: (c) =>
          CategoryFormCubit(c.read<CategoryRepository>(), existing: existing)
            ..load(),
      child: _CategoryForm(existing: existing, initialKind: kind),
    ),
  );
}

class _CategoryForm extends StatefulWidget {
  const _CategoryForm({this.existing, required this.initialKind});

  final Category? existing;
  final CategoryKind initialKind;

  @override
  State<_CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<_CategoryForm> {
  late final TextEditingController _name;
  late CategoryKind _kind;
  late String _iconId;
  String? _localNameError;

  bool get _isNew => widget.existing == null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _name = TextEditingController(text: existing?.name ?? '');
    _kind = existing?.kind ?? widget.initialKind;
    _iconId = existing?.iconId ?? 'other';
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryFormCubit, CategoryFormState>(
      listenWhen: (a, b) => a.outcome != b.outcome && b.outcome != null,
      listener: (context, state) {
        final l10n = context.l10n;
        final message = switch (state.outcome!) {
          CategoryOutcome.saved => l10n.categorySaved,
          CategoryOutcome.archived => l10n.categoryArchived,
          CategoryOutcome.deleted => l10n.categoryDeleted,
          CategoryOutcome.merged => l10n.categoryMerged(
            state.result?.name ?? '',
          ),
        };
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
        Navigator.of(context).pop(
          state.outcome == CategoryOutcome.saved ||
                  state.outcome == CategoryOutcome.merged
              ? state.result
              : null,
        );
      },
      builder: _form,
    );
  }

  Widget _form(BuildContext context, CategoryFormState state) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final existing = widget.existing;
    final nameError = _localNameError ?? state.nameError?.localize(l10n);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        PerchSpace.xl,
        0,
        PerchSpace.xl,
        PerchSpace.xl + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PerchLayout.formMaxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isNew ? l10n.newCategoryTitle : l10n.editCategoryTitle,
                style: text.titleMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: PerchSpace.md),
              if (_isNew) ...[
                SegmentedButton<CategoryKind>(
                  segments: [
                    ButtonSegment(
                      value: CategoryKind.expense,
                      label: Text(l10n.categoryKindExpense),
                    ),
                    ButtonSegment(
                      value: CategoryKind.income,
                      label: Text(l10n.categoryKindIncome),
                    ),
                  ],
                  selected: {_kind},
                  onSelectionChanged: (selection) =>
                      setState(() => _kind = selection.first),
                ),
                const SizedBox(height: PerchSpace.lg),
              ],
              TextField(
                controller: _name,
                autofocus: _isNew,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onChanged: (_) {
                  if (_localNameError != null) {
                    setState(() => _localNameError = null);
                  }
                },
                onSubmitted: (_) => _save(context),
                decoration: InputDecoration(
                  labelText: l10n.categoryNameLabel,
                  error: FieldError.of(nameError),
                ),
              ),
              const SizedBox(height: PerchSpace.lg),
              Text(
                l10n.categoryIconLabel,
                style: text.labelLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: PerchSpace.sm),
              _IconGrid(
                selected: _iconId,
                onSelected: (id) => setState(() => _iconId = id),
              ),
              if (state.problem != null) ...[
                const SizedBox(height: PerchSpace.lg),
                FormProblem(state.problem!.localize(l10n)),
              ],
              const SizedBox(height: PerchSpace.xl),
              PrimaryButton(
                expand: true,
                onPressed: state.busy ? null : () => _save(context),
                child: Text(l10n.saveCategory),
              ),
              if (existing != null && state.usage != null) ...[
                const SizedBox(height: PerchSpace.sm),
                ..._secondaryActions(context, state, existing),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Unused → Delete. In use → Archive (or Unarchive) and Merge.
  List<Widget> _secondaryActions(
    BuildContext context,
    CategoryFormState state,
    Category existing,
  ) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final cubit = context.read<CategoryFormCubit>();
    final destructive = TextButton.styleFrom(foregroundColor: scheme.error);
    final busy = state.busy;
    return [
      if (existing.archived)
        TextButton(
          onPressed: busy
              ? null
              : () => cubit.setArchived(
                  archived: false,
                  name: _name.text,
                  iconId: _iconId,
                ),
          child: Text(l10n.unarchiveCategoryAction),
        )
      else if (state.inUse)
        TextButton(
          style: destructive,
          onPressed: busy ? null : () => _confirmArchive(context, state),
          child: Text(l10n.archiveCategoryAction),
        ),
      if (state.inUse)
        TextButton(
          style: destructive,
          onPressed: busy ? null : () => _merge(context, state),
          child: Text(l10n.mergeCategoryAction),
        )
      else
        TextButton(
          style: destructive,
          onPressed: busy ? null : () => _confirmDelete(context, state),
          child: Text(l10n.deleteCategoryAction),
        ),
    ];
  }

  void _save(BuildContext context) {
    if (_name.text.trim().isEmpty) {
      setState(() => _localNameError = context.l10n.categoryNameRequired);
      return;
    }
    context.read<CategoryFormCubit>().save(
      name: _name.text,
      iconId: _iconId,
      kind: _kind,
    );
  }

  String get _displayName => widget.existing!.name;

  Future<void> _confirmArchive(
    BuildContext context,
    CategoryFormState state,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<CategoryFormCubit>();
    final confirmed = await _confirm(
      context,
      title: l10n.archiveCategoryTitle(_displayName),
      message:
          l10n.archiveCategoryMessage +
          (state.usage!.hasBudget ? l10n.categoryBudgetEnds : ''),
      action: l10n.archiveCategoryAction,
    );
    if (confirmed) {
      await cubit.setArchived(
        archived: true,
        name: _name.text,
        iconId: _iconId,
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    CategoryFormState state,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<CategoryFormCubit>();
    final confirmed = await _confirm(
      context,
      title: l10n.deleteCategoryTitle(_displayName),
      message:
          l10n.deleteCategoryMessage +
          (state.usage!.hasBudget ? l10n.categoryBudgetEnds : ''),
      action: l10n.deleteCategoryAction,
    );
    if (confirmed) await cubit.delete();
  }

  Future<void> _merge(BuildContext context, CategoryFormState state) async {
    final l10n = context.l10n;
    final cubit = context.read<CategoryFormCubit>();
    final target = await showDialog<Category>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(l10n.mergePickTitle(_displayName)),
        children: [
          if (state.mergeTargets.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: PerchSpace.xl),
              child: Text(l10n.mergeNoTargets),
            ),
          for (final c in state.mergeTargets)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: PerchSpace.xl,
              ),
              leading: Icon(AppIcons.of(c.iconId)),
              title: Text(c.name),
              onTap: () => Navigator.of(dialogContext).pop(c),
            ),
        ],
      ),
    );
    if (target == null || !context.mounted) return;
    final usage = state.usage!;
    final confirmed = await _confirm(
      context,
      title: l10n.mergeConfirmTitle(_displayName, target.name),
      message: l10n.mergeConfirmMessage(
        _displayName,
        target.name,
        usage.entryCount,
        usage.ruleCount,
        usage.hasBudget,
      ),
      action: l10n.mergeCategoriesConfirm,
    );
    if (confirmed) await cubit.merge(target);
  }

  /// Shows a confirmation dialog with a destructive primary action.
  Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String action,
  }) async {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}

/// Curated category icon grid, six to a row. Outlined at rest,
/// `secondaryContainer` when selected.
class _IconGrid extends StatelessWidget {
  const _IconGrid({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const ids = AppIcons.categoryIconIds;
    return GridView.count(
      crossAxisCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: PerchSpace.sm,
      crossAxisSpacing: PerchSpace.sm,
      children: [
        for (final (i, id) in ids.indexed)
          Center(
            child: Semantics(
              button: true,
              selected: id == selected,
              label: context.l10n.categoryIconOption(i + 1, ids.length),
              child: IconButton(
                onPressed: () => onSelected(id),
                isSelected: id == selected,
                icon: Icon(AppIcons.of(id)),
                style: IconButton.styleFrom(
                  minimumSize: const Size.square(48),
                  backgroundColor: id == selected
                      ? scheme.secondaryContainer
                      : null,
                  foregroundColor: id == selected
                      ? scheme.onSecondaryContainer
                      : scheme.onSurfaceVariant,
                  side: id == selected
                      ? BorderSide.none
                      : BorderSide(color: scheme.outlineVariant),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
