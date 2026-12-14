/// Orders budget standings: budgeted categories first, most pressured
/// (highest spent-to-budget ratio) leading; unbudgeted categories after,
/// highest spending first. Works over any DTO via the two accessors, since
/// server and client generate distinct BudgetStatus types.
void sortBudgetStatuses<T>(
  List<T> statuses, {
  required int? Function(T) budgetOf,
  required int Function(T) spentOf,
}) {
  statuses.sort((a, b) {
    final budgetA = budgetOf(a);
    final budgetB = budgetOf(b);
    if ((budgetA == null) != (budgetB == null)) {
      return budgetA == null ? 1 : -1; // Budgeted first.
    }
    if (budgetA != null && budgetB != null) {
      return (spentOf(b) / (budgetB == 0 ? 1 : budgetB)).compareTo(
        spentOf(a) / (budgetA == 0 ? 1 : budgetA),
      );
    }
    return spentOf(b).compareTo(spentOf(a));
  });
}
