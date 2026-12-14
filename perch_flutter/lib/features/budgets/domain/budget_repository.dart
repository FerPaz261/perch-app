import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for monthly category budgets (base currency, one per
/// category).
abstract interface class BudgetRepository {
  /// Every expense category's standing for the month: budgeted first.
  Future<List<BudgetStatus>> statusForMonth(int year, int month);

  Future<Budget> upsertBudget({
    required UuidValue categoryId,
    required int amountMinor,
  });

  Future<void> deleteBudget(UuidValue categoryId);
}
