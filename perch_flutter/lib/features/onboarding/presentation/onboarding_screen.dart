import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/errors/failures.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/local/data_transfer_service.dart';
import '../../../core/local/local_store.dart';
import '../../../core/widgets/locale_button.dart';
import '../../settings/domain/settings_repository.dart';
import 'cubit/onboarding_cubit.dart';
import 'cubit/onboarding_state.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/primary_button.dart';

/// Warm, two-step first-run flow: display name, then base currency. Calls
/// [onDone] once settings have been created on the server. When [onCancel]
/// is given, the flow gets a back button (e.g. returning to the first-run
/// welcome choice) so account creation can be abandoned.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.onDone, this.onCancel});

  final VoidCallback onDone;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(context.read<SettingsRepository>()),
      child: _OnboardingView(onDone: onDone, onCancel: onCancel),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView({required this.onDone, this.onCancel});

  final VoidCallback onDone;
  final VoidCallback? onCancel;

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final _pageController = PageController();
  int _step = 0;
  bool _importing = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToStep(int step) {
    if (MediaQuery.of(context).disableAnimations) {
      _pageController.jumpToPage(step);
    } else {
      _pageController.animateToPage(
        step,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  /// A backup file always carries its own [UserSettings] row (nothing else
  /// in Perch can exist without one), so a normal import satisfies
  /// [BootstrapGate]'s check immediately — [onDone] re-triggers that check
  /// and the app moves straight to the shell, skipping name/currency entry.
  /// Always re-keys (see [DataTransferService]): onboarding only ever runs
  /// on an empty local store, so there's nothing to preserve IDs against.
  Future<void> _importInstead() async {
    final messenger = ScaffoldMessenger.of(context);
    final store = context.read<LocalStore>();
    setState(() => _importing = true);
    try {
      final file = await openFile(
        acceptedTypeGroups: const [
          XTypeGroup(label: 'JSON', extensions: ['json']),
        ],
      );
      if (file == null) return; // Cancelled.
      final raw = await file.readAsString();
      final result = await DataTransferService(store).importJson(raw);
      final hasSettings =
          await UserSettings.db.findFirstRow(
            store.session,
            where: (t) => t.deletedAt.equals(null),
          ) !=
          null;
      if (!mounted) return;
      final l10n = context.l10n;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            hasSettings
                ? l10n.importSummary(result.imported, result.skipped)
                : l10n.onboardingImportIncomplete,
          ),
        ),
      );
      widget.onDone();
    } catch (e) {
      final failure = e is Failure ? e : failureFrom(e);
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(failure.localize(context.l10n))),
        );
      }
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onCancel = widget.onCancel;
    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        automaticallyImplyLeading: false,
        leading: onCancel == null ? null : BackButton(onPressed: onCancel),
        actions: const [
          LocaleButton(),
          SizedBox(width: PerchSpace.sm),
        ],
      ),
      body: SafeArea(
        child: BlocConsumer<OnboardingCubit, OnboardingState>(
          listener: (context, state) {
            if (state is OnboardingSuccess) {
              widget.onDone();
            } else if (state is OnboardingError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.failure.localize(l10n)),
                  action: SnackBarAction(
                    label: l10n.retry,
                    onPressed: () => context.read<OnboardingCubit>().submit(
                      languageCode: Localizations.localeOf(
                        context,
                      ).languageCode,
                    ),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<OnboardingCubit>();
            final submitting = state is OnboardingSubmitting;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: PerchLayout.formMaxWidth,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: PerchSpace.xl,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: PerchSpace.xl),
                      _StepIndicator(step: _step),
                      Expanded(
                        child: PageView(
                          controller: _pageController,
                          physics: const NeverScrollableScrollPhysics(),
                          onPageChanged: (step) => setState(() => _step = step),
                          children: [
                            _NameStep(
                              displayName: state.displayName,
                              onChanged: cubit.nameChanged,
                              onContinue: () => _goToStep(1),
                            ),
                            _CurrencyStep(
                              currency: state.currency,
                              onChanged: cubit.currencyChanged,
                              onBack: () => _goToStep(0),
                              onSubmit: () => cubit.submit(
                                languageCode: Localizations.localeOf(
                                  context,
                                ).languageCode,
                              ),
                              submitting: submitting,
                            ),
                          ],
                        ),
                      ),
                      if (_step == 0)
                        TextButton(
                          onPressed: _importing ? null : _importInstead,
                          child: Text(l10n.onboardingImportInstead),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Two small dots marking progress through the onboarding steps.
class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 2; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == step ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == step ? colors.primary : colors.outlineVariant,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}

class _NameStep extends StatelessWidget {
  const _NameStep({
    required this.displayName,
    required this.onChanged,
    required this.onContinue,
  });

  final String displayName;
  final ValueChanged<String> onChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final canContinue = displayName.trim().isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: PerchSpace.xxl),
        Text(
          l10n.onboardingNameTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: PerchSpace.sm),
        Text(
          l10n.onboardingNameSubtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: PerchSpace.xxl),
        TextFormField(
          initialValue: displayName,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: l10n.onboardingNameHint),
          onChanged: onChanged,
          onFieldSubmitted: (_) {
            if (canContinue) onContinue();
          },
        ),
        const Spacer(),
        PrimaryButton(
          expand: true,
          onPressed: canContinue ? onContinue : null,
          child: Text(l10n.onboardingContinue),
        ),
        const SizedBox(height: PerchSpace.xl),
      ],
    );
  }
}

class _CurrencyStep extends StatelessWidget {
  const _CurrencyStep({
    required this.currency,
    required this.onChanged,
    required this.onBack,
    required this.onSubmit,
    required this.submitting,
  });

  final OnboardingCurrency currency;
  final ValueChanged<OnboardingCurrency> onChanged;
  final VoidCallback onBack;
  final VoidCallback onSubmit;
  final bool submitting;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: PerchSpace.xxl),
        Text(l10n.onboardingCurrencyTitle, style: text.headlineMedium),
        const SizedBox(height: PerchSpace.sm),
        Text(
          l10n.onboardingCurrencySubtitle,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: PerchSpace.xxl),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: PerchSpace.md,
          runSpacing: PerchSpace.sm,
          children: [
            ChoiceChip(
              label: Text(l10n.onboardingCurrencyHnl),
              selected: currency == OnboardingCurrency.hnl,
              onSelected: (_) => onChanged(OnboardingCurrency.hnl),
            ),
            ChoiceChip(
              label: Text(l10n.onboardingCurrencyUsd),
              selected: currency == OnboardingCurrency.usd,
              onSelected: (_) => onChanged(OnboardingCurrency.usd),
            ),
          ],
        ),
        const SizedBox(height: PerchSpace.sm),
        Text(
          l10n.onboardingCurrencyHnlHint,
          style: text.labelSmall?.copyWith(color: colors.primary),
        ),
        const Spacer(),
        Row(
          children: [
            TextButton(
              onPressed: submitting ? null : onBack,
              child: Text(l10n.onboardingBack),
            ),
            const Spacer(),
            PrimaryButton(
              onPressed: submitting ? null : onSubmit,
              child: Text(l10n.onboardingStart),
            ),
          ],
        ),
        const SizedBox(height: PerchSpace.xl),
      ],
    );
  }
}
