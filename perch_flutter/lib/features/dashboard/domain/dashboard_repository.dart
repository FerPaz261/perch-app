import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for the Home screen's one-round-trip summary.
abstract interface class DashboardRepository {
  /// Net worth, per-currency totals, live accounts with balances, this
  /// month's income/expense in base currency, budget standings, due
  /// recurring rules, and the latest entries.
  Future<DashboardSummary> summary(int year, int month);
}
