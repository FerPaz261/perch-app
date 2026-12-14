import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../domain/budget_repository.dart';
import 'budgets_state.dart';

/// Drives the Budgets month view and applies budget edits.
class BudgetsCubit extends Cubit<BudgetsState> {
  BudgetsCubit(this._budgets)
    : super(BudgetsLoading(DateTime.now().year, DateTime.now().month));

  final BudgetRepository _budgets;

  Future<void> load() async {
    final s = state;
    emit(BudgetsLoading(s.year, s.month));
    await _fetch(s.year, s.month);
  }

  Future<void> previousMonth() {
    final prev = DateTime(state.year, state.month - 1);
    return goToMonth(prev.year, prev.month);
  }

  Future<void> nextMonth() {
    final next = DateTime(state.year, state.month + 1);
    return goToMonth(next.year, next.month);
  }

  Future<void> goToCurrentMonth() {
    final now = DateTime.now();
    return goToMonth(now.year, now.month);
  }

  Future<void> goToMonth(int year, int month) async {
    final s = state;
    if (s is BudgetsLoaded) {
      emit(
        BudgetsLoaded(
          year,
          month,
          statuses: s.statuses,
          refreshing: true,
        ),
      );
    } else {
      emit(BudgetsLoading(year, month));
    }
    await _fetch(year, month);
  }

  Future<void> refresh() => _fetch(state.year, state.month);

  /// Saves the budget and refreshes; resolves to the user-facing error
  /// message when it fails, null on success.
  Future<String?> saveBudget({
    required UuidValue categoryId,
    required int amountMinor,
  }) async {
    try {
      await _budgets.upsertBudget(
        categoryId: categoryId,
        amountMinor: amountMinor,
      );
      await _fetch(state.year, state.month);
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }

  /// Removes the budget; resolves like [saveBudget].
  Future<String?> removeBudget(UuidValue categoryId) async {
    try {
      await _budgets.deleteBudget(categoryId);
      await _fetch(state.year, state.month);
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }

  Future<void> _fetch(int year, int month) async {
    try {
      final statuses = await _budgets.statusForMonth(year, month);
      final current = state;
      if (current.year != year || current.month != month) return;
      emit(BudgetsLoaded(year, month, statuses: statuses));
    } on Failure catch (f) {
      if (state.year == year && state.month == month) {
        emit(BudgetsError(year, month, f.message));
      }
    }
  }
}
