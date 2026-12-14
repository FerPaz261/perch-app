import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../../categories/domain/category_repository.dart';
import '../../../recurring/domain/recurring_repository.dart';
import '../../domain/dashboard_repository.dart';
import 'dashboard_state.dart';

/// Loads the Home summary for the current month (per the user's clock),
/// plus category labels for the recent-entries rows. Also applies the
/// one-tap confirm/skip of due recurring rules.
class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(this._dashboard, this._categories, this._recurring)
    : super(const DashboardLoading());

  final DashboardRepository _dashboard;
  final CategoryRepository _categories;
  final RecurringRepository _recurring;

  Future<void> load() async {
    emit(const DashboardLoading());
    await refresh();
  }

  /// Re-fetches without a loading flash when data is already on screen.
  Future<void> refresh() async {
    final now = DateTime.now();
    try {
      final results = await Future.wait<Object>([
        _dashboard.summary(now.year, now.month),
        _categories.list(includeArchived: true),
      ]);
      // The cubit can be disposed while the fetch is in flight (a session
      // mode change rebuilds the shell); the fresh shell loads on its own.
      if (isClosed) return;
      emit(
        DashboardLoaded(
          summary: results[0] as DashboardSummary,
          categories: results[1] as List<Category>,
        ),
      );
    } on Failure catch (f) {
      if (isClosed) return;
      if (state is! DashboardLoaded) emit(DashboardError(f.message));
    }
  }

  /// Posts the due occurrence; resolves to the user-facing error message
  /// when it fails, null on success. [amountMinor] overrides the rule's
  /// stored amount for this occurrence only.
  Future<String?> confirmRecurring(UuidValue id, {int? amountMinor}) async {
    try {
      await _recurring.confirm(id, amountMinor: amountMinor);
      await refresh();
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }

  /// Advances past the due occurrence without posting; resolves like
  /// [confirmRecurring].
  Future<String?> skipRecurring(UuidValue id) async {
    try {
      await _recurring.skip(id);
      await refresh();
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }
}
