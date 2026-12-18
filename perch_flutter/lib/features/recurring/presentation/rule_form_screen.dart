import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/l10n/l10n.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../accounts/domain/account_repository.dart';
import '../../categories/domain/category_repository.dart';
import '../domain/recurring_repository.dart';
import 'cubit/rule_form_cubit.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/perch_choice_chip.dart';

/// Create or edit a recurring entry. Pushed as a full-screen dialog; pops
/// with `true` on save or delete.
class RuleFormScreen extends StatelessWidget {
  const RuleFormScreen({super.key, this.existing});

  final RecurringRule? existing;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => RuleFormCubit(
        c.read<RecurringRepository>(),
        c.read<AccountRepository>(),
        c.read<CategoryRepository>(),
      )..load(),
      child: _RuleFormView(existing: existing),
    );
  }
}

class _RuleFormView extends StatefulWidget {
  const _RuleFormView({this.existing});

  final RecurringRule? existing;

  @override
  State<_RuleFormView> createState() => _RuleFormViewState();
}

class _RuleFormViewState extends State<_RuleFormView> {
  late final TextEditingController _description;
  late final TextEditingController _amount;
  late final TextEditingController _foreignAmount;

  late TransactionType _type;
  UuidValue? _accountId;
  UuidValue? _categoryId;
  late RecurrenceFrequency _frequency;
  late DateTime _nextDue;
  DateTime? _endDate;
  late bool _autoPost;
  late bool _active;
  late bool _hasForeignPrice;
  String? _amountError;
  String? _descriptionError;
  String? _foreignAmountError;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _description = TextEditingController(text: existing?.description ?? '');
    _amount = TextEditingController(
      text: existing == null
          ? ''
          : (existing.amountMinor / 100).toStringAsFixed(2),
    );
    _foreignAmount = TextEditingController(
      text: existing?.foreignAmountMinor == null
          ? ''
          : (existing!.foreignAmountMinor! / 100).toStringAsFixed(2),
    );
    _type = existing?.type ?? TransactionType.expense;
    _accountId = existing?.accountId;
    _categoryId = existing?.categoryId;
    _frequency = existing?.frequency ?? RecurrenceFrequency.monthly;
    final due = existing?.nextDueDate ?? DateTime.now();
    _nextDue = DateTime.utc(due.year, due.month, due.day);
    _endDate = existing?.endDate;
    _autoPost = existing?.autoPost ?? false;
    _active = existing?.active ?? true;
    _hasForeignPrice = existing?.foreignCurrency != null;
  }

  @override
  void dispose() {
    _description.dispose();
    _amount.dispose();
    _foreignAmount.dispose();
    super.dispose();
  }

  /// Perch only ever supports two currencies at once (see `perch_logic`'s
  /// `supportedCurrencies`), so "the foreign currency" for a rule is always
  /// simply the other one relative to its account — no picker needed.
  String _otherCurrency(String accountCurrency) =>
      accountCurrency == 'HNL' ? 'USD' : 'HNL';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<RuleFormCubit, RuleFormState>(
      listener: (context, state) {
        if (state is RuleFormSaved) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.ruleSaved)));
          Navigator.of(context).pop(true);
        } else if (state is RuleFormDeleted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.ruleDeleted)));
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          bottom: const ScrollHairline(),
          title: Text(_isEditing ? l10n.editRuleTitle : l10n.newRuleTitle),
        ),
        body: switch (state) {
          RuleFormLoading() => const SingleChildScrollView(
            child: FormSkeleton(fields: 5),
          ),
          RuleFormLoadError(:final failure) => EmptyState(
            icon: Icons.cloud_off_outlined,
            title: l10n.bootstrapErrorTitle,
            message: failure.localize(l10n),
            action: OutlinedButton(
              onPressed: context.read<RuleFormCubit>().load,
              child: Text(l10n.retry),
            ),
          ),
          final RuleFormReady ready when ready.accounts.isEmpty => EmptyState(
            art: PerchArt.emptyNest,
            title: l10n.needAccountTitle,
            message: l10n.needAccountMessage,
          ),
          final RuleFormReady ready => _form(context, ready),
          RuleFormSaved() || RuleFormDeleted() => const SizedBox.shrink(),
        },
      ),
    );
  }

  Widget _form(BuildContext context, RuleFormReady ready) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final accountId =
        _accountId ??
        (ready.accounts.isEmpty ? null : ready.accounts.first.account.id);
    final account = ready.accounts
        .where((a) => a.account.id == accountId)
        .firstOrNull;
    final kind = _type == TransactionType.income
        ? CategoryKind.income
        : CategoryKind.expense;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PerchLayout.formMaxWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(PerchSpace.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<TransactionType>(
                  // Selection reads from the fill; a check would squeeze labels.
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: TransactionType.expense,
                      label: Text(l10n.typeExpense),
                    ),
                    ButtonSegment(
                      value: TransactionType.income,
                      label: Text(l10n.typeIncome),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (selection) => setState(() {
                    _type = selection.first;
                    final newKind = _type == TransactionType.income
                        ? CategoryKind.income
                        : CategoryKind.expense;
                    final current = ready.categories
                        .where((c) => c.id == _categoryId)
                        .firstOrNull;
                    if (current != null && current.kind != newKind) {
                      _categoryId = null;
                    }
                  }),
                ),
                const SizedBox(height: PerchSpace.xl),
                TextField(
                  controller: _description,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: l10n.ruleDescriptionLabel,
                    hintText: l10n.ruleDescriptionHint,
                    error: FieldError.of(_descriptionError),
                  ),
                ),
                const SizedBox(height: PerchSpace.xl),
                TextField(
                  controller: _amount,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.amountLabel,
                    prefixText: account == null
                        ? null
                        : '${Money.symbol(account.account.currency)} ',
                    error: FieldError.of(_amountError),
                  ),
                ),
                if (account != null) ...[
                  const SizedBox(height: PerchSpace.sm),
                  _ForeignPriceSection(
                    otherCurrency: _otherCurrency(account.account.currency),
                    hasForeignPrice: _hasForeignPrice,
                    autoPost: _autoPost,
                    amountController: _foreignAmount,
                    amountError: _foreignAmountError,
                    onToggled: (v) => setState(() {
                      _hasForeignPrice = v;
                      if (!v) _foreignAmountError = null;
                    }),
                  ),
                ],
                const SizedBox(height: PerchSpace.xl),
                _chipSection(
                  label: l10n.accountLabel,
                  children: [
                    for (final a in ready.accounts)
                      PerchChoiceChip(
                        icon: AppIcons.of(a.account.iconId),
                        label: Text(a.account.name),
                        selected: a.account.id == accountId,
                        onSelected: (_) =>
                            setState(() => _accountId = a.account.id),
                      ),
                  ],
                ),
                const SizedBox(height: PerchSpace.lg),
                _chipSection(
                  label: l10n.categoryLabel,
                  children: [
                    for (final c in ready.categoriesFor(kind))
                      PerchChoiceChip(
                        icon: AppIcons.of(c.iconId),
                        label: Text(c.name),
                        selected: c.id == _categoryId,
                        onSelected: (selected) => setState(
                          () => _categoryId = selected ? c.id : null,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: PerchSpace.lg),
                _chipSection(
                  label: l10n.frequencyLabel,
                  children: [
                    for (final (frequency, label) in [
                      (RecurrenceFrequency.weekly, l10n.frequencyWeekly),
                      (RecurrenceFrequency.biweekly, l10n.frequencyBiweekly),
                      (RecurrenceFrequency.monthly, l10n.frequencyMonthly),
                      (RecurrenceFrequency.yearly, l10n.frequencyYearly),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: _frequency == frequency,
                        onSelected: (_) =>
                            setState(() => _frequency = frequency),
                      ),
                  ],
                ),
                const SizedBox(height: PerchSpace.xl),
                _dateField(
                  label: l10n.nextDueLabel,
                  value: _nextDue,
                  onPicked: (d) => setState(() => _nextDue = d),
                ),
                const SizedBox(height: PerchSpace.xl),
                _dateField(
                  label: l10n.endDateLabel,
                  value: _endDate,
                  onPicked: (d) => setState(() => _endDate = d),
                  onCleared: () => setState(() => _endDate = null),
                ),
                const SizedBox(height: PerchSpace.sm),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.autoPostLabel, style: text.bodyLarge),
                  subtitle: Text(
                    _hasForeignPrice
                        ? l10n.autoPostForeignPriceHelp
                        : l10n.autoPostHelp,
                    style: text.bodySmall,
                  ),
                  value: _autoPost,
                  onChanged: _hasForeignPrice
                      ? null
                      : (v) => setState(() => _autoPost = v),
                ),
                if (_isEditing)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.activeLabel, style: text.bodyLarge),
                    subtitle: Text(l10n.activeHelp, style: text.bodySmall),
                    value: _active,
                    onChanged: (v) => setState(() => _active = v),
                  ),
                if (ready.error != null) ...[
                  const SizedBox(height: PerchSpace.lg),
                  FormProblem(ready.error!.localize(l10n)),
                ],
                const SizedBox(height: PerchSpace.xl),
                PrimaryButton(
                  expand: true,
                  onPressed: ready.submitting
                      ? null
                      : () => _submit(context, accountId, account),
                  child: Text(l10n.saveRule),
                ),
                if (_isEditing) ...[
                  const SizedBox(height: PerchSpace.sm),
                  TextButton(
                    onPressed: ready.submitting
                        ? null
                        : () => _confirmDelete(context),
                    style: TextButton.styleFrom(
                      foregroundColor: scheme.error,
                    ),
                    child: Text(l10n.deleteRuleAction),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chipSection({
    required String label,
    required List<Widget> children,
  }) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: text.labelLarge?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: PerchSpace.sm),
        Wrap(spacing: 8, runSpacing: 8, children: children),
      ],
    );
  }

  Widget _dateField({
    required String label,
    required DateTime? value,
    required ValueChanged<DateTime> onPicked,
    VoidCallback? onCleared,
  }) {
    return TextField(
      readOnly: true,
      controller: TextEditingController(
        text: value == null ? '' : Dates.shortDate(context, value),
      ),
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: value != null && onCleared != null
            ? IconButton(
                icon: const Icon(Icons.close),
                tooltip: context.l10n.noEndDate,
                onPressed: onCleared,
              )
            : const Icon(Icons.calendar_today_outlined),
      ),
      onTap: () async {
        final now = DateTime.now();
        final picked = await showDatePicker(
          context: context,
          initialDate: value ?? now,
          firstDate: DateTime(now.year - 1),
          lastDate: DateTime(now.year + 15),
        );
        if (picked != null) {
          onPicked(DateTime.utc(picked.year, picked.month, picked.day));
        }
      },
    );
  }

  void _submit(
    BuildContext context,
    UuidValue? accountId,
    AccountWithBalance? account,
  ) {
    final l10n = context.l10n;
    final amount = Money.parse(_amount.text);
    final description = _description.text.trim();
    final foreignAmount = _hasForeignPrice
        ? Money.parse(_foreignAmount.text)
        : null;
    setState(() {
      _amountError = (amount == null || amount <= 0)
          ? l10n.amountInvalid
          : null;
      _descriptionError = description.isEmpty
          ? l10n.ruleDescriptionRequired
          : null;
      _foreignAmountError = _hasForeignPrice && (foreignAmount ?? 0) <= 0
          ? l10n.amountInvalid
          : null;
    });
    if (_amountError != null ||
        _descriptionError != null ||
        _foreignAmountError != null ||
        accountId == null) {
      return;
    }
    context.read<RuleFormCubit>().submit(
      id: widget.existing?.id,
      accountId: accountId,
      categoryId: _categoryId,
      type: _type,
      amountMinor: amount!,
      foreignAmountMinor: _hasForeignPrice ? foreignAmount : null,
      foreignCurrency: _hasForeignPrice && account != null
          ? _otherCurrency(account.account.currency)
          : null,
      description: description,
      frequency: _frequency,
      nextDueDate: _nextDue,
      endDate: _endDate,
      autoPost: _autoPost,
      active: _active,
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<RuleFormCubit>();
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteRuleTitle),
        content: Text(l10n.deleteRuleMessage),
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
            child: Text(l10n.deleteRuleAction),
          ),
        ],
      ),
    );
    if (confirmed == true) await cubit.delete(widget.existing!.id!);
  }
}

/// The optional "priced in the other currency" toggle + reference-price
/// field. Disabled while auto-post is on: a foreign-priced rule can only
/// ever be confirmed by hand, since the local charge isn't known until the
/// day it's billed.
class _ForeignPriceSection extends StatelessWidget {
  const _ForeignPriceSection({
    required this.otherCurrency,
    required this.hasForeignPrice,
    required this.autoPost,
    required this.amountController,
    required this.amountError,
    required this.onToggled,
  });

  final String otherCurrency;
  final bool hasForeignPrice;
  final bool autoPost;
  final TextEditingController amountController;
  final String? amountError;
  final ValueChanged<bool> onToggled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final reduced = MediaQuery.of(context).disableAnimations;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            l10n.foreignPriceLabel(otherCurrency),
            style: text.bodyLarge,
          ),
          subtitle: Text(
            l10n.foreignPriceHelp(otherCurrency),
            style: text.bodySmall,
          ),
          value: hasForeignPrice,
          onChanged: autoPost ? null : onToggled,
        ),
        AnimatedSize(
          duration: reduced ? Duration.zero : const Duration(milliseconds: 220),
          curve: Curves.easeOutQuart,
          alignment: Alignment.topCenter,
          child: hasForeignPrice
              ? Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 4),
                  child: TextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.foreignAmountLabel(otherCurrency),
                      prefixText: '${Money.symbol(otherCurrency)} ',
                      error: FieldError.of(amountError),
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
