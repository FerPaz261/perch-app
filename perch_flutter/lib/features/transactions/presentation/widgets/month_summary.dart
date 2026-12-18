import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/money_text.dart';
import '../../../../core/widgets/summary_strip.dart';
import '../cubit/activity_state.dart';

/// The month's income / expenses / net in base currency — one quiet row,
/// no cards. Transfers are excluded (they don't change net worth).
class MonthSummary extends StatelessWidget {
  const MonthSummary({super.key, required this.state});

  final ActivityLoaded state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SummaryStrip(
      items: [
        SummaryItem(
          l10n.activityIncome,
          MoneyText(
            state.activity.incomeBaseMinor,
            state.baseCurrency,
            type: TransactionType.income,
          ),
        ),
        SummaryItem(
          l10n.activityExpenses,
          MoneyText(
            state.activity.expenseBaseMinor,
            state.baseCurrency,
            type: TransactionType.expense,
          ),
        ),
        SummaryItem(
          l10n.activityNet,
          MoneyText(state.netBaseMinor, state.baseCurrency, signed: true),
        ),
      ],
    );
  }
}
