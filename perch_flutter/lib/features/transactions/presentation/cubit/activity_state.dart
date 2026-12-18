import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../../../core/utils/money.dart';

/// Active list filters. All null means "everything this month".
class ActivityFilters extends Equatable {
  const ActivityFilters({
    this.accountId,
    this.categoryId,
    this.type,
    this.search,
  });

  final UuidValue? accountId;
  final UuidValue? categoryId;
  final TransactionType? type;
  final String? search;

  bool get isActive =>
      accountId != null ||
      categoryId != null ||
      type != null ||
      (search != null && search!.isNotEmpty);

  static const _unset = Object();

  ActivityFilters copyWith({
    Object? accountId = _unset,
    Object? categoryId = _unset,
    Object? type = _unset,
    Object? search = _unset,
  }) => ActivityFilters(
    accountId: identical(accountId, _unset)
        ? this.accountId
        : accountId as UuidValue?,
    categoryId: identical(categoryId, _unset)
        ? this.categoryId
        : categoryId as UuidValue?,
    type: identical(type, _unset) ? this.type : type as TransactionType?,
    search: identical(search, _unset) ? this.search : search as String?,
  );

  @override
  List<Object?> get props => [accountId, categoryId, type, search];
}

/// One calendar day of entries with its net movement in base currency
/// (transfers excluded — they don't change net worth).
class DayGroup extends Equatable {
  const DayGroup(this.day, this.entries, this.netBaseMinor);

  final DateTime day;
  final List<MoneyTransaction> entries;
  final int netBaseMinor;

  @override
  List<Object?> get props => [day, entries, netBaseMinor];
}

sealed class ActivityState extends Equatable {
  const ActivityState(this.year, this.month);

  final int year;
  final int month;

  @override
  List<Object?> get props => [year, month];
}

final class ActivityLoading extends ActivityState {
  const ActivityLoading(super.year, super.month);
}

final class ActivityError extends ActivityState {
  const ActivityError(super.year, super.month, this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [...super.props, failure];
}

final class ActivityLoaded extends ActivityState {
  ActivityLoaded({
    required int year,
    required int month,
    required this.activity,
    required this.accounts,
    required this.categories,
    required this.rates,
    required this.baseCurrency,
    required this.filters,
    this.refreshing = false,
  }) : accountsById = {for (final a in accounts) a.account.id!: a.account},
       categoriesById = {for (final c in categories) c.id!: c},
       super(year, month);

  final MonthActivity activity;

  /// Every account (archived included) so rows can always name their
  /// account, and the add sheet can offer the live ones.
  final List<AccountWithBalance> accounts;
  final List<Category> categories;

  /// Base-currency units per 1 unit of quote currency, keyed by quote.
  final Map<String, double> rates;
  final String baseCurrency;
  final ActivityFilters filters;

  /// True while paging/refreshing with stale data still on screen.
  final bool refreshing;

  final Map<UuidValue, Account> accountsById;
  final Map<UuidValue, Category> categoriesById;

  int get netBaseMinor => activity.incomeBaseMinor - activity.expenseBaseMinor;

  /// Converts to base currency with the user's manual rate, mirroring the
  /// server's per-entry rounding.
  int toBase(int minor, String currency) => currency == baseCurrency
      ? minor
      : Money.convert(minor, rates[currency] ?? 1);

  /// Entries grouped by calendar day, newest day first (server order is
  /// already date desc).
  List<DayGroup> get dayGroups {
    final groups = <DateTime, List<MoneyTransaction>>{};
    for (final tx in activity.transactions) {
      final day = DateTime(tx.date.year, tx.date.month, tx.date.day);
      groups.putIfAbsent(day, () => []).add(tx);
    }
    return [
      for (final entry in groups.entries)
        DayGroup(entry.key, entry.value, _dayNet(entry.value)),
    ];
  }

  int _dayNet(List<MoneyTransaction> entries) {
    var net = 0;
    for (final tx in entries) {
      switch (tx.type) {
        case TransactionType.income:
          net += toBase(tx.amountMinor, tx.currency);
        case TransactionType.expense:
          net -= toBase(tx.amountMinor, tx.currency);
        case TransactionType.transfer:
          break;
      }
    }
    return net;
  }

  @override
  List<Object?> get props => [
    ...super.props,
    activity,
    accounts,
    categories,
    rates,
    baseCurrency,
    filters,
    refreshing,
  ];
}
