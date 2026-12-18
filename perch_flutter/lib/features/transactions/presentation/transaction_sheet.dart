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
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../accounts/domain/account_repository.dart';
import '../../accounts/presentation/account_form_screen.dart';
import '../../categories/domain/category_repository.dart';
import '../../categories/presentation/category_sheet.dart';
import '../domain/transaction_repository.dart';
import 'cubit/transaction_form_cubit.dart';
import 'cubit/transaction_form_state.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/widgets/adaptive_sheet.dart';
import '../../../core/widgets/perch_choice_chip.dart';

/// Opens the add/edit entry form: a bottom sheet on phones, a dialog from
/// 840dp. Resolves to true when an entry was saved or deleted.
Future<bool?> showTransactionSheet(
  BuildContext context, {
  MoneyTransaction? existing,
}) {
  Widget form(BuildContext _) => BlocProvider(
    create: (c) => TransactionFormCubit(
      c.read<TransactionRepository>(),
      c.read<AccountRepository>(),
      c.read<CategoryRepository>(),
      keepCategoryId: existing?.categoryId,
    )..load(),
    child: _TransactionForm(existing: existing),
  );

  return showPerchSheet<bool>(context, builder: form);
}

class _TransactionForm extends StatefulWidget {
  const _TransactionForm({this.existing});

  final MoneyTransaction? existing;

  @override
  State<_TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<_TransactionForm> {
  late TransactionType _type;
  UuidValue? _accountId;
  UuidValue? _counterAccountId;
  UuidValue? _categoryId;
  late DateTime _date;

  late final TextEditingController _amount;
  late final TextEditingController _received;
  late final TextEditingController _note;
  String? _amountError;
  String? _receivedError;

  @override
  void initState() {
    super.initState();
    final tx = widget.existing;
    _type = tx?.type ?? TransactionType.expense;
    _accountId = tx?.accountId;
    _counterAccountId = tx?.counterAccountId;
    _categoryId = tx?.categoryId;
    final d = tx?.date ?? DateTime.now();
    _date = DateTime.utc(d.year, d.month, d.day);
    _amount = TextEditingController(
      text: tx == null ? '' : (tx.amountMinor / 100).toStringAsFixed(2),
    );
    _received = TextEditingController(
      text: tx?.counterAmountMinor == null
          ? ''
          : (tx!.counterAmountMinor! / 100).toStringAsFixed(2),
    );
    _note = TextEditingController(text: tx?.note ?? '');
  }

  @override
  void dispose() {
    _amount.dispose();
    _received.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<TransactionFormCubit, TransactionFormState>(
      listener: (context, state) {
        if (state is TransactionFormSaved) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.entrySaved)));
          Navigator.of(context).pop(true);
        } else if (state is TransactionFormDeleted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.entryDeleted)));
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) => switch (state) {
        TransactionFormLoading() => const FormSkeleton(),
        TransactionFormLoadError(:final failure) => SingleChildScrollView(
          child: EmptyState(
            icon: Icons.cloud_off_outlined,
            title: l10n.bootstrapErrorTitle,
            message: failure.localize(l10n),
            action: OutlinedButton(
              onPressed: context.read<TransactionFormCubit>().load,
              child: Text(l10n.retry),
            ),
          ),
        ),
        final TransactionFormReady ready when ready.accounts.isEmpty =>
          SingleChildScrollView(
            child: EmptyState(
              art: PerchArt.emptyNest,
              title: l10n.needAccountTitle,
              message: l10n.needAccountMessage,
              action: FilledButton.icon(
                onPressed: () => _createFirstAccount(context),
                icon: const Icon(Icons.add),
                label: Text(l10n.addAccount),
              ),
            ),
          ),
        final TransactionFormReady ready => _form(context, ready),
        TransactionFormSaved() ||
        TransactionFormDeleted() => const SizedBox.shrink(),
      },
    );
  }

  Future<void> _createFirstAccount(BuildContext context) async {
    final cubit = context.read<TransactionFormCubit>();
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const AccountFormScreen(),
      ),
    );
    if (created == true) await cubit.load();
  }

  /// Trailing chip action: creates a new category of the active kind and selects it.
  Future<void> _createCategory(BuildContext context) async {
    final cubit = context.read<TransactionFormCubit>();
    final created = await showCategorySheet(
      context,
      kind: _type == TransactionType.income
          ? CategoryKind.income
          : CategoryKind.expense,
    );
    if (created == null || !mounted) return;
    cubit.addCategory(created);
    setState(() => _categoryId = created.id);
  }

  Widget _form(BuildContext context, TransactionFormReady ready) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final accounts = ready.accounts;
    final accountId =
        _accountId ?? (accounts.isEmpty ? null : accounts.first.account.id);
    final account = accounts
        .where((a) => a.account.id == accountId)
        .firstOrNull;
    final counterOptions = [
      for (final a in accounts)
        if (a.account.id != accountId) a,
    ];
    final counter = counterOptions
        .where((a) => a.account.id == _counterAccountId)
        .firstOrNull;
    final isTransfer = _type == TransactionType.transfer;
    final crossCurrency =
        isTransfer &&
        counter != null &&
        account != null &&
        counter.account.currency != account.account.currency;
    final transferBlocked = isTransfer && accounts.length < 2;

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
                widget.existing == null
                    ? l10n.newEntryTitle
                    : l10n.editEntryTitle,
                style: text.titleMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: PerchSpace.md),
              SegmentedButton<TransactionType>(
                segments: [
                  ButtonSegment(
                    value: TransactionType.expense,
                    label: Text(l10n.typeExpense),
                  ),
                  ButtonSegment(
                    value: TransactionType.income,
                    label: Text(l10n.typeIncome),
                  ),
                  ButtonSegment(
                    value: TransactionType.transfer,
                    label: Text(l10n.typeTransfer),
                  ),
                ],
                selected: {_type},
                showSelectedIcon: false,
                onSelectionChanged: (selection) => setState(() {
                  _type = selection.first;
                  if (_type == TransactionType.transfer) {
                    _categoryId = null;
                  } else {
                    _counterAccountId = null;
                    _received.clear();
                    _receivedError = null;
                    // A category from the other kind no longer applies.
                    final kind = _type == TransactionType.income
                        ? CategoryKind.income
                        : CategoryKind.expense;
                    final current = ready.categories
                        .where((c) => c.id == _categoryId)
                        .firstOrNull;
                    if (current != null && current.kind != kind) {
                      _categoryId = null;
                    }
                  }
                }),
              ),
              const SizedBox(height: PerchSpace.xl),
              // Centered currency symbol and amount input.
              _AmountField(
                controller: _amount,
                symbol: account == null
                    ? null
                    : Money.symbol(account.account.currency),
                autofocus: widget.existing == null,
                error: _amountError,
              ),
              const SizedBox(height: PerchSpace.xl),
              _chipSection(
                label: isTransfer ? l10n.fromAccountLabel : l10n.accountLabel,
                children: [
                  for (final a in accounts)
                    PerchChoiceChip(
                      icon: AppIcons.of(a.account.iconId),
                      label: Text(a.account.name),
                      selected: a.account.id == accountId,
                      onSelected: (_) => setState(() {
                        _accountId = a.account.id;
                        if (_counterAccountId == a.account.id) {
                          _counterAccountId = null;
                        }
                      }),
                    ),
                ],
              ),
              if (isTransfer) ...[
                const SizedBox(height: PerchSpace.lg),
                if (transferBlocked)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 20,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: PerchSpace.sm),
                      Expanded(
                        child: Text(
                          l10n.transferNeedsTwoAccounts,
                          style: text.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  _chipSection(
                    label: l10n.toAccountLabel,
                    children: [
                      for (final a in counterOptions)
                        PerchChoiceChip(
                          icon: AppIcons.of(a.account.iconId),
                          label: Text(a.account.name),
                          selected: a.account.id == _counterAccountId,
                          onSelected: (_) => setState(
                            () => _counterAccountId = a.account.id,
                          ),
                        ),
                    ],
                  ),
                if (crossCurrency) ...[
                  const SizedBox(height: PerchSpace.lg),
                  TextField(
                    controller: _received,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.receivedInLabel(counter.account.currency),
                      prefixText: '${Money.symbol(counter.account.currency)} ',
                      error: FieldError.of(_receivedError),
                      helperText: l10n.conversionRateNote(
                        account.account.currency,
                        counter.account.currency,
                      ),
                      helperMaxLines: 3,
                    ),
                  ),
                ],
              ] else ...[
                const SizedBox(height: PerchSpace.lg),
                _chipSection(
                  label: l10n.categoryLabel,
                  children: [
                    for (final c in ready.categoriesFor(
                      _type == TransactionType.income
                          ? CategoryKind.income
                          : CategoryKind.expense,
                    ))
                      PerchChoiceChip(
                        icon: AppIcons.of(c.iconId),
                        label: Text(c.name),
                        selected: c.id == _categoryId,
                        onSelected: (selected) => setState(
                          () => _categoryId = selected ? c.id : null,
                        ),
                      ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: Text(l10n.newCategoryChip),
                      onPressed: ready.submitting
                          ? null
                          : () => _createCategory(context),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: PerchSpace.lg),
              _dateSection(context),
              const SizedBox(height: PerchSpace.lg),
              TextField(
                controller: _note,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.noteLabel,
                  hintText: l10n.noteHint,
                ),
              ),
              if (ready.error != null) ...[
                const SizedBox(height: PerchSpace.lg),
                FormProblem(ready.error!.localize(l10n)),
              ],
              const SizedBox(height: PerchSpace.xl),
              PrimaryButton(
                expand: true,
                onPressed: ready.submitting || transferBlocked
                    ? null
                    : () => _submit(context, ready, accountId, crossCurrency),
                child: Text(l10n.saveEntry),
              ),
              if (widget.existing != null) ...[
                const SizedBox(height: PerchSpace.sm),
                TextButton(
                  onPressed: ready.submitting
                      ? null
                      : () => _confirmDelete(context),
                  style: TextButton.styleFrom(foregroundColor: scheme.error),
                  child: Text(l10n.delete),
                ),
              ],
            ],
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
        Wrap(
          spacing: PerchSpace.sm,
          runSpacing: PerchSpace.sm,
          children: children,
        ),
      ],
    );
  }

  Widget _dateSection(BuildContext context) {
    final l10n = context.l10n;
    final todayLocal = DateTime.now();
    final today = DateTime.utc(
      todayLocal.year,
      todayLocal.month,
      todayLocal.day,
    );
    final yesterday = today.subtract(const Duration(days: 1));
    final isCustom = _date != today && _date != yesterday;
    return _chipSection(
      label: l10n.dateLabel,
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

  void _submit(
    BuildContext context,
    TransactionFormReady ready,
    UuidValue? accountId,
    bool crossCurrency,
  ) {
    final l10n = context.l10n;
    final amountMinor = Money.parse(_amount.text);
    final receivedMinor = crossCurrency ? Money.parse(_received.text) : null;
    setState(() {
      _amountError = (amountMinor == null || amountMinor <= 0)
          ? l10n.amountInvalid
          : null;
      _receivedError =
          crossCurrency && (receivedMinor == null || receivedMinor <= 0)
          ? l10n.receivedInvalid
          : null;
    });
    if (_amountError != null || _receivedError != null || accountId == null) {
      return;
    }
    final isTransfer = _type == TransactionType.transfer;
    final note = _note.text.trim();
    context.read<TransactionFormCubit>().submit(
      id: widget.existing?.id,
      accountId: accountId,
      type: _type,
      amountMinor: amountMinor!,
      date: _date,
      categoryId: isTransfer ? null : _categoryId,
      counterAccountId: isTransfer ? _counterAccountId : null,
      counterAmountMinor: crossCurrency ? receivedMinor : null,
      note: note.isEmpty ? null : note,
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<TransactionFormCubit>();
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteEntryTitle),
        content: Text(l10n.deleteEntryMessage),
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
            child: Text(l10n.deleteEntryAction),
          ),
        ],
      ),
    );
    if (confirmed == true) await cubit.delete(widget.existing!.id!);
  }
}

/// Centered currency symbol and Ultra-styled amount input, dynamically sized
/// to its content. Shows a bottom hairline that switches to ink on focus and
/// `error` with an inline message when invalid.
class _AmountField extends StatefulWidget {
  const _AmountField({
    required this.controller,
    required this.symbol,
    required this.autofocus,
    this.error,
  });

  final TextEditingController controller;
  final String? symbol;
  final bool autofocus;
  final String? error;

  @override
  State<_AmountField> createState() => _AmountFieldState();
}

class _AmountFieldState extends State<_AmountField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final focused = _focus.hasFocus;
    final error = widget.error;
    final symbol = widget.symbol;
    final style = text.displayMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    const none = InputBorder.none;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(
            l10n.amountLabel,
            textAlign: TextAlign.center,
            style: text.labelLarge?.copyWith(
              color: focused ? scheme.onSurface : scheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: PerchSpace.xs),
        // The whole band focuses the field, not just the digits.
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _focus.requestFocus,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              if (symbol != null)
                ExcludeSemantics(
                  child: Text(
                    '$symbol ',
                    style: style?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ),
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 48),
                  child: IntrinsicWidth(
                    child: Semantics(
                      label: l10n.amountLabel,
                      child: TextField(
                        controller: widget.controller,
                        focusNode: _focus,
                        autofocus: widget.autofocus,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style: style,
                        decoration: InputDecoration(
                          isCollapsed: true,
                          contentPadding: EdgeInsets.zero,
                          border: none,
                          enabledBorder: none,
                          focusedBorder: none,
                          errorBorder: none,
                          focusedErrorBorder: none,
                          disabledBorder: none,
                          hintText: l10n.amountHint,
                          // Lighter than real digits, so 0.00 never reads
                          // as an amount.
                          hintStyle: style?.copyWith(color: scheme.outline),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: PerchSpace.sm),
        AnimatedContainer(
          duration: PerchMotion.of(context, PerchMotion.short),
          height: error != null || focused
              ? PerchStroke.ink
              : PerchStroke.hairline,
          color: error != null
              ? scheme.error
              : focused
              ? scheme.onSurface
              : scheme.outlineVariant,
        ),
        if (error != null) ...[
          const SizedBox(height: PerchSpace.xs),
          FieldError(error),
        ],
      ],
    );
  }
}
