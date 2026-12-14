import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../../accounts/domain/account_repository.dart';
import '../../../categories/domain/category_repository.dart';
import '../../../settings/domain/settings_repository.dart';
import '../../domain/transaction_repository.dart';
import 'activity_state.dart';

/// Drives the Activity month view: one month of entries plus the lookup
/// data (accounts, categories, rates) the list needs to render itself.
/// With [fixedAccountId] set it powers an account-detail ledger instead,
/// pinned to that account.
class ActivityCubit extends Cubit<ActivityState> {
  ActivityCubit(
    this._transactions,
    this._accounts,
    this._categories,
    this._settings, {
    this.fixedAccountId,
  }) : super(
         ActivityLoading(DateTime.now().year, DateTime.now().month),
       );

  final TransactionRepository _transactions;
  final AccountRepository _accounts;
  final CategoryRepository _categories;
  final SettingsRepository _settings;

  /// Locks the view to one account (account detail screen).
  final UuidValue? fixedAccountId;

  ActivityFilters _filters = const ActivityFilters();

  Future<void> load() async {
    final s = state;
    emit(ActivityLoading(s.year, s.month));
    try {
      final [
        settings as UserSettings?,
        ratesList,
        accounts,
        categories,
      ] = await Future.wait<Object?>([
        _settings.getSettings(),
        _settings.listExchangeRates(),
        _accounts.listWithBalances(includeArchived: true),
        _categories.list(includeArchived: true),
      ]);
      final activity = await _fetchMonth(s.year, s.month);
      emit(
        ActivityLoaded(
          year: s.year,
          month: s.month,
          activity: activity,
          accounts: accounts as List<AccountWithBalance>,
          categories: categories as List<Category>,
          rates: {
            for (final r in ratesList as List<ExchangeRate>)
              r.quoteCurrency: r.rate,
          },
          baseCurrency: settings?.baseCurrency ?? 'HNL',
          filters: _filters,
        ),
      );
    } on Failure catch (f) {
      emit(ActivityError(s.year, s.month, f.message));
    }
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
    if (s is! ActivityLoaded) {
      emit(ActivityLoading(year, month));
      return load();
    }
    emit(_rebuilt(s, year: year, month: month, refreshing: true));
    await _reloadMonth(year, month);
  }

  Future<void> setAccountFilter(UuidValue? accountId) =>
      _applyFilters(_filters.copyWith(accountId: accountId));

  Future<void> setCategoryFilter(UuidValue? categoryId) =>
      _applyFilters(_filters.copyWith(categoryId: categoryId));

  Future<void> setTypeFilter(TransactionType? type) =>
      _applyFilters(_filters.copyWith(type: type));

  Future<void> setSearch(String? search) async {
    final cleaned = (search == null || search.trim().isEmpty)
        ? null
        : search.trim();
    if (cleaned == _filters.search) return;
    await _applyFilters(_filters.copyWith(search: cleaned));
  }

  Future<void> clearFilters() => _applyFilters(const ActivityFilters());

  /// Re-fetches the visible month and account balances (after an entry is
  /// added, edited, or removed) without a loading flash.
  Future<void> refresh() async {
    final s = state;
    if (s is! ActivityLoaded) return load();
    try {
      final results = await Future.wait([
        _fetchMonth(s.year, s.month),
        _accounts.listWithBalances(includeArchived: true),
      ]);
      // The cubit can be disposed while the fetch is in flight (a session
      // mode change rebuilds the shell); the fresh shell loads on its own.
      if (isClosed) return;
      emit(
        _rebuilt(
          s,
          activity: results[0] as MonthActivity,
          accounts: results[1] as List<AccountWithBalance>,
        ),
      );
    } on Failure {
      // Keep showing the last good month; the next explicit action retries.
    }
  }

  Future<void> _applyFilters(ActivityFilters filters) async {
    _filters = filters;
    final s = state;
    if (s is! ActivityLoaded) return;
    emit(_rebuilt(s, filters: filters, refreshing: true));
    await _reloadMonth(s.year, s.month);
  }

  Future<void> _reloadMonth(int year, int month) async {
    final s = state;
    if (s is! ActivityLoaded) return;
    try {
      final activity = await _fetchMonth(year, month);
      final current = state;
      if (current is! ActivityLoaded ||
          current.year != year ||
          current.month != month ||
          current.filters != _filters) {
        return; // A newer request superseded this one.
      }
      emit(_rebuilt(current, activity: activity, refreshing: false));
    } on Failure catch (f) {
      emit(ActivityError(year, month, f.message));
    }
  }

  Future<MonthActivity> _fetchMonth(int year, int month) =>
      _transactions.listMonth(
        year,
        month,
        accountId: fixedAccountId ?? _filters.accountId,
        categoryId: _filters.categoryId,
        type: _filters.type,
        search: _filters.search,
      );

  ActivityLoaded _rebuilt(
    ActivityLoaded s, {
    int? year,
    int? month,
    MonthActivity? activity,
    List<AccountWithBalance>? accounts,
    ActivityFilters? filters,
    bool? refreshing,
  }) => ActivityLoaded(
    year: year ?? s.year,
    month: month ?? s.month,
    activity: activity ?? s.activity,
    accounts: accounts ?? s.accounts,
    categories: s.categories,
    rates: s.rates,
    baseCurrency: s.baseCurrency,
    filters: filters ?? s.filters,
    refreshing: refreshing ?? s.refreshing,
  );
}
