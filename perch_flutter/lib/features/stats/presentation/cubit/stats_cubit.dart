import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../domain/stats_repository.dart';

sealed class StatsState extends Equatable {
  const StatsState(this.year, this.month);

  final int year;
  final int month;

  @override
  List<Object?> get props => [year, month];
}

final class StatsLoading extends StatsState {
  const StatsLoading(super.year, super.month);
}

final class StatsError extends StatsState {
  const StatsError(super.year, super.month, this.message);

  final String message;

  @override
  List<Object?> get props => [...super.props, message];
}

final class StatsLoaded extends StatsState {
  const StatsLoaded(
    super.year,
    super.month, {
    required this.spends,
    required this.cashflow,
    this.refreshing = false,
  });

  /// Largest first (server order).
  final List<CategorySpend> spends;

  /// Oldest first, zero-filled, ending at the displayed month.
  final List<CashflowPoint> cashflow;

  final bool refreshing;

  bool get isEmpty =>
      spends.isEmpty &&
      cashflow.every(
        (p) => p.incomeBaseMinor == 0 && p.expenseBaseMinor == 0,
      );

  /// The displayed month's point (the last one), if any.
  CashflowPoint? get current => cashflow.lastOrNull;

  /// Spent in the displayed month, base currency.
  int get spentMinor => current?.expenseBaseMinor ?? 0;

  /// Spending change against the month before (positive = spent more);
  /// null when there's no earlier month or it had no spending to compare.
  int? get spentChangeMinor {
    if (cashflow.length < 2) return null;
    final previous = cashflow[cashflow.length - 2].expenseBaseMinor;
    if (previous == 0) return null;
    return spentMinor - previous;
  }

  @override
  List<Object?> get props => [...super.props, spends, cashflow, refreshing];
}

/// Drives the Stats month view.
class StatsCubit extends Cubit<StatsState> {
  StatsCubit(this._stats)
    : super(StatsLoading(DateTime.now().year, DateTime.now().month));

  final StatsRepository _stats;

  Future<void> load() async {
    final s = state;
    emit(StatsLoading(s.year, s.month));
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
    if (s is StatsLoaded) {
      emit(
        StatsLoaded(
          year,
          month,
          spends: s.spends,
          cashflow: s.cashflow,
          refreshing: true,
        ),
      );
    } else {
      emit(StatsLoading(year, month));
    }
    await _fetch(year, month);
  }

  Future<void> refresh() => _fetch(state.year, state.month);

  Future<void> _fetch(int year, int month) async {
    try {
      final results = await Future.wait<Object>([
        _stats.categorySpend(year, month),
        _stats.cashflow(year, month, months: 6),
      ]);
      if (state.year != year || state.month != month) return;
      emit(
        StatsLoaded(
          year,
          month,
          spends: results[0] as List<CategorySpend>,
          cashflow: results[1] as List<CashflowPoint>,
        ),
      );
    } on Failure catch (f) {
      if (state.year == year && state.month == month) {
        emit(StatsError(year, month, f.message));
      }
    }
  }
}
