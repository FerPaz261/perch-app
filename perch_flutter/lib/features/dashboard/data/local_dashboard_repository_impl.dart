import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;
import 'package:serverpod_database/serverpod_database.dart'
    show ColumnOrderingOperations;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_balances.dart';
import '../../../core/local/local_store.dart';
import '../domain/dashboard_repository.dart';

/// Local SQLite implementation of [DashboardRepository], assembling the home
/// summary with `perch_logic`.
class LocalDashboardRepositoryImpl implements DashboardRepository {
  const LocalDashboardRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<DashboardSummary> summary(int year, int month) async {
    try {
      if (month < 1 || month > 12) {
        throw PerchException(
          message: 'Month must be between 1 and 12.',
          code: logic.PerchErrorCode.invalidMonth.name,
        );
      }
      final converter = await _store.converter();

      // Net worth includes archived accounts (the money still exists); the
      // account cards on Home hide them.
      final allAccounts = await localAccountsWithBalances(
        _store,
        converter: converter,
        includeArchived: true,
      );
      var netWorth = 0;
      final totalsByCurrency = <String, int>{};
      for (final entry in allAccounts) {
        netWorth += entry.balanceBaseMinor;
        totalsByCurrency[entry.account.currency] =
            (totalsByCurrency[entry.account.currency] ?? 0) +
            entry.balanceMinor;
      }

      final start = DateTime.utc(year, month);
      final end = DateTime.utc(year, month + 1);
      final monthTransactions = await MoneyTransaction.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) & (t.date >= start) & (t.date < end),
      );
      final totals = _store.guard(
        () => logic.monthTotals(monthTransactions.asTxEntries, converter),
      );

      final budgets = await _budgetStatuses(totals.spentByCategory);
      final dueRecurring = await RecurringRule.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) &
            t.active.equals(true) &
            t.autoPost.equals(false) &
            (t.nextDueDate <= DateTime.now().toUtc()),
        orderBy: (t) => t.nextDueDate,
      );
      final recentTransactions = await MoneyTransaction.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
        orderByList: (t) => [t.date.desc(), t.createdAt.desc()],
        limit: 5,
      );

      return DashboardSummary(
        netWorthBaseMinor: netWorth,
        currencyTotals: [
          for (final entry in totalsByCurrency.entries)
            CurrencyTotal(currency: entry.key, totalMinor: entry.value),
        ],
        accounts: [
          for (final entry in allAccounts)
            if (!entry.account.archived) entry,
        ],
        monthIncomeBaseMinor: totals.incomeBaseMinor,
        monthExpenseBaseMinor: totals.expenseBaseMinor,
        budgets: budgets,
        dueRecurring: dueRecurring,
        recentTransactions: recentTransactions,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  /// Budget standing per budgeted category, most pressured first (highest
  /// spent-to-budget ratio).
  Future<List<BudgetStatus>> _budgetStatuses(
    Map<UuidValue, int> spentByCategory,
  ) async {
    final budgets = await Budget.db.find(
      _store.session,
      where: (t) => t.deletedAt.equals(null),
    );
    if (budgets.isEmpty) return [];

    final categories = await Category.db.find(
      _store.session,
      where: (t) => t.deletedAt.equals(null),
    );
    final categoriesById = {for (final c in categories) c.id!: c};

    final statuses = <BudgetStatus>[
      for (final budget in budgets)
        if (categoriesById[budget.categoryId] case final category?)
          BudgetStatus(
            category: category,
            budgetMinor: budget.amountMinor,
            spentMinor: spentByCategory[budget.categoryId] ?? 0,
          ),
    ];
    logic.sortBudgetStatuses(
      statuses,
      budgetOf: (s) => s.budgetMinor,
      spentOf: (s) => s.spentMinor,
    );
    return statuses;
  }
}
