import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

sealed class BudgetsState extends Equatable {
  const BudgetsState(this.year, this.month);

  final int year;
  final int month;

  @override
  List<Object?> get props => [year, month];
}

final class BudgetsLoading extends BudgetsState {
  const BudgetsLoading(super.year, super.month);
}

final class BudgetsError extends BudgetsState {
  const BudgetsError(super.year, super.month, this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [...super.props, failure];
}

final class BudgetsLoaded extends BudgetsState {
  const BudgetsLoaded(
    super.year,
    super.month, {
    required this.statuses,
    this.refreshing = false,
  });

  /// Budgeted categories first (most pressured first), then the rest.
  final List<BudgetStatus> statuses;

  /// True while paging with stale data still on screen.
  final bool refreshing;

  List<BudgetStatus> get budgeted => [
    for (final s in statuses)
      if (s.budgetMinor != null) s,
  ];

  List<BudgetStatus> get unbudgeted => [
    for (final s in statuses)
      if (s.budgetMinor == null) s,
  ];

  /// Total budget minus total spent across budgeted categories; negative
  /// when the month is over budget overall.
  int get leftToSpendMinor => budgetLeftMinor(statuses);

  /// Sum of every budgeted category's monthly amount.
  int get budgetTotalMinor => budgetTotal(statuses);

  /// Days left in the displayed month, today included; null when the
  /// displayed month isn't the current one.
  int? daysToGo(DateTime now) {
    if (now.year != year || now.month != month) return null;
    return DateTime(year, month + 1, 0).day - now.day + 1;
  }

  @override
  List<Object?> get props => [...super.props, statuses, refreshing];
}

/// Total budget minus total spent across budgeted categories (unbudgeted
/// ones are ignored); negative when over overall. Shared by Budgets and
/// Home so both screens show the same number.
int budgetLeftMinor(Iterable<BudgetStatus> statuses) {
  var left = 0;
  for (final s in statuses) {
    final budget = s.budgetMinor;
    if (budget != null) left += budget - s.spentMinor;
  }
  return left;
}

/// Sum of the monthly amounts of budgeted categories.
int budgetTotal(Iterable<BudgetStatus> statuses) {
  var total = 0;
  for (final s in statuses) {
    total += s.budgetMinor ?? 0;
  }
  return total;
}
