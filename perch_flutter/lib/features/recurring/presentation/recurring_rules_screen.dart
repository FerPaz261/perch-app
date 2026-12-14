import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../core/strings/app_strings.dart';
import '../../../core/sync/synced_refresh.dart';
import '../../../core/utils/dates.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/ledger_row.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../../core/widgets/money_text.dart';
import '../../accounts/domain/account_repository.dart';
import '../domain/recurring_repository.dart';
import 'cubit/rules_cubit.dart';
import 'rule_form_screen.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/theme/tokens.dart';

/// Manager for recurring entries, reached from Settings.
class RecurringRulesScreen extends StatelessWidget {
  const RecurringRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => RulesCubit(
        c.read<RecurringRepository>(),
        c.read<AccountRepository>(),
      )..load(),
      child: const _RulesView(),
    );
  }
}

class _RulesView extends StatelessWidget {
  const _RulesView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<RulesCubit>();
    final state = cubit.state;

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        title: const Text(AppStrings.recurringTitle),
      ),
      floatingActionButton: state is RulesLoaded && state.rules.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => _openForm(context),
              icon: const Icon(Icons.add),
              label: const Text(AppStrings.addRule),
            )
          : null,
      body: switch (state) {
        RulesLoading() => const PageSkeleton(),
        RulesError(:final message) => EmptyState(
          icon: Icons.cloud_off_outlined,
          title: AppStrings.bootstrapErrorTitle,
          message: message,
          action: OutlinedButton(
            onPressed: cubit.load,
            child: const Text(AppStrings.retry),
          ),
        ),
        RulesLoaded(rules: []) => EmptyState(
          art: PerchArt.leafRing,
          title: AppStrings.recurringEmptyTitle,
          message: AppStrings.recurringEmptyMessage,
          action: FilledButton.icon(
            onPressed: () => _openForm(context),
            icon: const Icon(Icons.add),
            label: const Text(AppStrings.addRule),
          ),
        ),
        final RulesLoaded loaded => RefreshIndicator(
          onRefresh: syncedRefresh(context, cubit.refresh),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: PerchLayout.listMaxWidth,
              ),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 96),
                children: [
                  for (final rule in loaded.rules)
                    _RuleTile(
                      rule: rule,
                      account: loaded.accountsById[rule.accountId],
                      onTap: () => _openForm(context, existing: rule),
                    ),
                ],
              ),
            ),
          ),
        ),
      },
    );
  }

  Future<void> _openForm(
    BuildContext context, {
    RecurringRule? existing,
  }) async {
    final cubit = context.read<RulesCubit>();
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => RuleFormScreen(existing: existing),
      ),
    );
    if (changed == true) await cubit.refresh();
  }
}

class _RuleTile extends StatelessWidget {
  const _RuleTile({required this.rule, this.account, required this.onTap});

  final RecurringRule rule;
  final Account? account;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final frequency = switch (rule.frequency) {
      RecurrenceFrequency.weekly => AppStrings.frequencyWeekly,
      RecurrenceFrequency.biweekly => AppStrings.frequencyBiweekly,
      RecurrenceFrequency.monthly => AppStrings.frequencyMonthly,
      RecurrenceFrequency.yearly => AppStrings.frequencyYearly,
    };
    final parts = [
      frequency,
      AppStrings.nextDueOn(Dates.shortDate(rule.nextDueDate)),
      if (rule.autoPost) AppStrings.autoPostLabel,
      if (!rule.active) AppStrings.pausedLabel,
    ];

    final income = rule.type == TransactionType.income;
    return LedgerRow(
      onTap: onTap,
      leading: LedgerAvatar(
        icon: Icons.autorenew,
        background: income
            ? scheme.tertiaryContainer
            : scheme.surfaceContainerHighest,
        foreground: income
            ? scheme.onTertiaryContainer
            : scheme.onSurfaceVariant,
      ),
      title: rule.description,
      meta: parts.join(' · '),
      trailing: MoneyText(
        rule.amountMinor,
        account?.currency ?? '',
        type: rule.type,
      ),
    );
  }
}
