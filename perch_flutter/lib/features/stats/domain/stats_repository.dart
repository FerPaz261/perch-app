import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for the Stats screen's aggregations (base currency).
abstract interface class StatsRepository {
  /// Spending per category for the month, largest first.
  Future<List<CategorySpend>> categorySpend(int year, int month);

  /// Income/expense per month for the [months] ending at [year]/[month],
  /// oldest first, zero-filled.
  Future<List<CashflowPoint>> cashflow(int year, int month, {int months});
}
