import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/strings/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_icons.dart';
import '../domain/account_repository.dart';
import 'cubit/account_form_cubit.dart';
import 'cubit/account_form_state.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/perch_choice_chip.dart';
import 'widgets/account_labels.dart';

/// Create or edit a single account. Pushed as a full-screen dialog; pops
/// with `true` on a successful save or delete so the caller can refresh.
class AccountFormScreen extends StatelessWidget {
  const AccountFormScreen({super.key, this.existing});

  final AccountWithBalance? existing;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountFormCubit(context.read<AccountRepository>()),
      child: _AccountFormView(existing: existing),
    );
  }
}

class _AccountFormView extends StatefulWidget {
  const _AccountFormView({this.existing});

  final AccountWithBalance? existing;

  @override
  State<_AccountFormView> createState() => _AccountFormViewState();
}

class _AccountFormViewState extends State<_AccountFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _balanceController = TextEditingController();
  final _dateController = TextEditingController();

  late AccountType _type;
  late String _currency;
  late DateTime _openingDate;
  late String _iconId;
  late int _colorIndex;
  late bool _archived;
  bool _iconTouched = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing?.account;
    _nameController.text = existing?.name ?? '';
    _type = existing?.type ?? AccountType.checking;
    _currency = existing?.currency ?? 'HNL';
    _openingDate = existing?.openingDate ?? DateTime.now();
    _iconId = existing?.iconId ?? _defaultIconFor(_type);
    _colorIndex = existing?.colorIndex ?? 0;
    _archived = existing?.archived ?? false;
    _iconTouched = existing != null;
    _balanceController.text = existing == null
        ? '0.00'
        : (existing.openingBalanceMinor / 100).toStringAsFixed(2);
    _dateController.text = Dates.shortDate(_openingDate);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _balanceController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  String _defaultIconFor(AccountType type) => switch (type) {
    AccountType.checking => 'bank',
    AccountType.savings => 'savings',
    AccountType.cash => 'cash',
    AccountType.creditCard => 'card',
  };

  void _onTypeChanged(AccountType type) {
    setState(() {
      _type = type;
      if (!_isEditing && !_iconTouched) {
        _iconId = _defaultIconFor(type);
      }
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _openingDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, now.month, now.day),
    );
    if (picked != null) {
      setState(() {
        _openingDate = picked;
        _dateController.text = Dates.shortDate(picked);
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final cubit = context.read<AccountFormCubit>();
    final openingBalanceMinor = Money.parse(_balanceController.text)!;
    // Calendar dates travel as UTC midnight so they never shift a day when
    // serialized (same convention as transaction dates).
    final openingDate = DateTime.utc(
      _openingDate.year,
      _openingDate.month,
      _openingDate.day,
    );
    if (_isEditing) {
      cubit.update(
        id: widget.existing!.account.id!,
        name: _nameController.text.trim(),
        type: _type,
        openingBalanceMinor: openingBalanceMinor,
        openingDate: openingDate,
        iconId: _iconId,
        colorIndex: _colorIndex,
        archived: _archived,
      );
    } else {
      cubit.create(
        name: _nameController.text.trim(),
        type: _type,
        currency: _currency,
        openingBalanceMinor: openingBalanceMinor,
        openingDate: openingDate,
        iconId: _iconId,
        colorIndex: _colorIndex,
      );
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteAccountTitle),
        content: const Text(AppStrings.deleteAccountMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(AppStrings.deleteAccountAction),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      context.read<AccountFormCubit>().delete(widget.existing!.account.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<AccountFormCubit, AccountFormState>(
      listener: (context, state) {
        if (state is AccountFormSaved) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            const SnackBar(content: Text(AppStrings.accountSaved)),
          );
          Navigator.of(context).pop(true);
        } else if (state is AccountFormDeleted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            const SnackBar(content: Text(AppStrings.accountDeleted)),
          );
          Navigator.of(context).pop(true);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          bottom: const ScrollHairline(),
          title: Text(
            _isEditing
                ? AppStrings.editAccountTitle
                : AppStrings.newAccountTitle,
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
                        controller: _nameController,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: AppStrings.accountNameLabel,
                          hintText: AppStrings.accountNameHint,
                        ),
                        errorBuilder: FieldError.builder,
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? AppStrings.accountNameRequired
                            : null,
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      Text(
                        AppStrings.accountTypeLabel,
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: PerchSpace.sm),
                      // Four types wrap cleanly as icon chips on narrow phones.
                      Wrap(
                        spacing: PerchSpace.sm,
                        runSpacing: PerchSpace.sm,
                        children: [
                          for (final type in AccountType.values)
                            PerchChoiceChip(
                              icon: AppIcons.of(_defaultIconFor(type)),
                              label: Text(accountTypeLabel(type)),
                              selected: _type == type,
                              onSelected: (_) => _onTypeChanged(type),
                            ),
                        ],
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      Text(
                        AppStrings.accountCurrencyLabel,
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: PerchSpace.sm),
                      SegmentedButton<String>(
                        // Selection reads from the fill; a check would squeeze labels.
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                            value: 'HNL',
                            label: Text(AppStrings.currencyHnlLabel),
                          ),
                          ButtonSegment(
                            value: 'USD',
                            label: Text(AppStrings.currencyUsdLabel),
                          ),
                        ],
                        selected: {_currency},
                        onSelectionChanged: _isEditing
                            ? null
                            : (selection) =>
                                  setState(() => _currency = selection.first),
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: PerchSpace.xs),
                        Text(
                          AppStrings.accountCurrencyLocked,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                      const SizedBox(height: PerchSpace.xl),
                      TextFormField(
                        controller: _balanceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(
                          labelText: AppStrings.openingBalanceLabel,
                          prefixText: '${Money.symbol(_currency)} ',
                          helperText: AppStrings.openingBalanceHelp,
                          helperMaxLines: 2,
                        ),
                        errorBuilder: FieldError.builder,
                        validator: (value) => Money.parse(value ?? '') == null
                            ? AppStrings.openingBalanceInvalid
                            : null,
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      TextFormField(
                        controller: _dateController,
                        readOnly: true,
                        decoration: const InputDecoration(
                          labelText: AppStrings.openingDateLabel,
                          suffixIcon: Icon(Icons.calendar_today_outlined),
                        ),
                        onTap: _pickDate,
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      Text(
                        AppStrings.accountIconLabel,
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: PerchSpace.sm),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final id in AppIcons.accountIconIds)
                            ChoiceChip(
                              label: Icon(AppIcons.of(id), size: 20),
                              selected: _iconId == id,
                              onSelected: (_) => setState(() {
                                _iconId = id;
                                _iconTouched = true;
                              }),
                            ),
                        ],
                      ),
                      const SizedBox(height: PerchSpace.xl),
                      Text(
                        AppStrings.accountColorLabel,
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: PerchSpace.sm),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (
                            var i = 0;
                            i < AppColors.accountPalette(context).length;
                            i++
                          )
                            _ColorSwatch(
                              family: AppColors.accountPalette(context)[i],
                              selected: _colorIndex == i,
                              onTap: () => setState(() => _colorIndex = i),
                            ),
                        ],
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: PerchSpace.xl),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            AppStrings.archivedLabel,
                            style: textTheme.bodyLarge,
                          ),
                          subtitle: Text(
                            AppStrings.archiveHelp,
                            style: textTheme.bodySmall,
                          ),
                          value: _archived,
                          onChanged: (value) =>
                              setState(() => _archived = value),
                        ),
                      ],
                      const SizedBox(height: PerchSpace.xl),
                      BlocBuilder<AccountFormCubit, AccountFormState>(
                        builder: (context, state) {
                          if (state is! AccountFormError) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: PerchSpace.lg,
                            ),
                            child: FormProblem(state.message),
                          );
                        },
                      ),
                      BlocBuilder<AccountFormCubit, AccountFormState>(
                        builder: (context, state) {
                          final submitting = state is AccountFormSubmitting;
                          return PrimaryButton(
                            expand: true,
                            onPressed: submitting ? null : _submit,
                            child: const Text(AppStrings.saveAccount),
                          );
                        },
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: PerchSpace.sm),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: colors.error,
                          ),
                          onPressed: _confirmDelete,
                          child: const Text(AppStrings.deleteAccountAction),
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
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.family,
    required this.selected,
    required this.onTap,
  });

  final ColorFamily family;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 28,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: family.color,
            shape: BoxShape.circle,
          ),
          child: selected
              ? Icon(Icons.check, color: family.onColor, size: 20)
              : null,
        ),
      ),
    );
  }
}
