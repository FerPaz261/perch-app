import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../../budgets/presentation/cubit/budgets_state.dart'
    show budgetLeftMinor;

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

final class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

final class DashboardError extends DashboardState {
  const DashboardError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

final class DashboardLoaded extends DashboardState {
  DashboardLoaded({required this.summary, required this.categories})
    : categoriesById = {for (final c in categories) c.id!: c},
      accountsById = {
        for (final a in summary.accounts) a.account.id!: a.account,
      };

  final DashboardSummary summary;

  /// All categories (archived included) so recent rows keep their labels.
  final List<Category> categories;

  final Map<UuidValue, Category> categoriesById;
  final Map<UuidValue, Account> accountsById;

  /// This month's income minus expenses in base currency (transfers don't
  /// move net worth).
  int get monthNetBaseMinor =>
      summary.monthIncomeBaseMinor - summary.monthExpenseBaseMinor;

  /// Whether any category has a budget this month.
  bool get hasBudgets => summary.budgets.any((b) => b.budgetMinor != null);

  /// Left to spend across budgeted categories (same number as Budgets).
  int get budgetsLeftMinor => budgetLeftMinor(summary.budgets);

  @override
  List<Object?> get props => [summary, categories];
}
