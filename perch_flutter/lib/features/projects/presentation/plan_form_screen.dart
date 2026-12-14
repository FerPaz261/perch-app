import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/strings/app_strings.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_icons.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../domain/project_repository.dart';
import 'cubit/plan_form_cubit.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/primary_button.dart';

/// Create or edit a plan. Pushed as a full-screen dialog; pops with `true`
/// on save or delete so the caller can refresh.
class PlanFormScreen extends StatelessWidget {
  const PlanFormScreen({super.key, this.existing});

  final Project? existing;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => PlanFormCubit(c.read<ProjectRepository>()),
      child: _PlanFormView(existing: existing),
    );
  }
}

class _PlanFormView extends StatefulWidget {
  const _PlanFormView({this.existing});

  final Project? existing;

  @override
  State<_PlanFormView> createState() => _PlanFormViewState();
}

class _PlanFormViewState extends State<_PlanFormView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _target;
  late final TextEditingController _note;
  late final TextEditingController _dateController;

  DateTime? _targetDate;
  late String _iconId;
  late bool _archived;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _name = TextEditingController(text: existing?.name ?? '');
    _target = TextEditingController(
      text: existing == null
          ? ''
          : (existing.targetAmountMinor / 100).toStringAsFixed(2),
    );
    _note = TextEditingController(text: existing?.note ?? '');
    _targetDate = existing?.targetDate;
    _dateController = TextEditingController(
      text: _targetDate == null ? '' : Dates.shortDate(_targetDate!),
    );
    _iconId = existing?.iconId ?? AppIcons.projectIconIds.first;
    _archived = existing?.archived ?? false;
  }

  @override
  void dispose() {
    _name.dispose();
    _target.dispose();
    _note.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final settingsState = context.watch<SettingsCubit>().state;
    final baseCurrency = settingsState is SettingsLoaded
        ? (settingsState.settings?.baseCurrency ?? 'HNL')
        : 'HNL';
    return BlocConsumer<PlanFormCubit, PlanFormState>(
      listener: (context, state) {
        if (state is PlanFormSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.planSaved)),
          );
          Navigator.of(context).pop(true);
        } else if (state is PlanFormDeleted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.planDeleted)),
          );
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          bottom: const ScrollHairline(),
          title: Text(
            _isEditing ? AppStrings.editPlanTitle : AppStrings.newPlanTitle,
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: PerchLayout.formMaxWidth,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(PerchSpace.xl),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _name,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: AppStrings.planNameLabel,
                          hintText: AppStrings.planNameHint,
                        ),
                        errorBuilder: FieldError.builder,
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? AppStrings.planNameRequired
                            : null,
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      TextFormField(
                        controller: _target,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: AppStrings.planTargetLabel,
                          prefixText: '${Money.symbol(baseCurrency)} ',
                        ),
                        errorBuilder: FieldError.builder,
                        validator: (value) {
                          final minor = Money.parse(value ?? '');
                          return (minor == null || minor <= 0)
                              ? AppStrings.planTargetInvalid
                              : null;
                        },
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      TextFormField(
                        controller: _dateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: AppStrings.planTargetDateLabel,
                          suffixIcon: _targetDate == null
                              ? const Icon(Icons.calendar_today_outlined)
                              : IconButton(
                                  icon: const Icon(Icons.close),
                                  tooltip: AppStrings.planClearTargetDate,
                                  onPressed: () => setState(() {
                                    _targetDate = null;
                                    _dateController.clear();
                                  }),
                                ),
                        ),
                        onTap: _pickDate,
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      Text(AppStrings.planIconLabel, style: text.labelLarge),
                      const SizedBox(height: PerchSpace.sm),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final id in AppIcons.projectIconIds)
                            ChoiceChip(
                              label: Icon(AppIcons.of(id), size: 20),
                              selected: _iconId == id,
                              onSelected: (_) => setState(() => _iconId = id),
                            ),
                        ],
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      TextFormField(
                        controller: _note,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: AppStrings.planNoteLabel,
                          hintText: AppStrings.noteHint,
                        ),
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: PerchSpace.lg),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            AppStrings.archivedLabel,
                            style: text.bodyLarge,
                          ),
                          subtitle: Text(
                            AppStrings.planArchiveHelp,
                            style: text.bodySmall,
                          ),
                          value: _archived,
                          onChanged: (value) =>
                              setState(() => _archived = value),
                        ),
                      ],
                      const SizedBox(height: PerchSpace.xl),
                      if (state is PlanFormError) ...[
                        FormProblem(state.message),
                        const SizedBox(height: PerchSpace.lg),
                      ],
                      PrimaryButton(
                        expand: true,
                        onPressed: state is PlanFormSubmitting ? null : _submit,
                        child: const Text(AppStrings.savePlan),
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: PerchSpace.sm),
                        TextButton(
                          onPressed: state is PlanFormSubmitting
                              ? null
                              : _confirmDelete,
                          style: TextButton.styleFrom(
                            foregroundColor: scheme.error,
                          ),
                          child: const Text(AppStrings.deletePlanAction),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? DateTime(now.year, now.month + 3),
      firstDate: DateTime(now.year, now.month),
      lastDate: DateTime(now.year + 15),
    );
    if (picked != null) {
      setState(() {
        _targetDate = DateTime.utc(picked.year, picked.month, picked.day);
        _dateController.text = Dates.shortDate(_targetDate!);
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final cubit = context.read<PlanFormCubit>();
    final targetAmountMinor = Money.parse(_target.text)!;
    final note = _note.text.trim();
    if (_isEditing) {
      cubit.update(
        id: widget.existing!.id!,
        name: _name.text.trim(),
        targetAmountMinor: targetAmountMinor,
        targetDate: _targetDate,
        iconId: _iconId,
        note: note.isEmpty ? null : note,
        archived: _archived,
      );
    } else {
      cubit.create(
        name: _name.text.trim(),
        targetAmountMinor: targetAmountMinor,
        targetDate: _targetDate,
        iconId: _iconId,
        note: note.isEmpty ? null : note,
      );
    }
  }

  Future<void> _confirmDelete() async {
    final cubit = context.read<PlanFormCubit>();
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.deletePlanTitle),
        content: const Text(AppStrings.deletePlanMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.deletePlanAction),
          ),
        ],
      ),
    );
    if (confirmed == true) await cubit.delete(widget.existing!.id!);
  }
}
