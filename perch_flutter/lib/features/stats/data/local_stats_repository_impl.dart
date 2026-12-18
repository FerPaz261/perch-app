import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_store.dart';
import '../domain/stats_repository.dart';

/// Local SQLite implementation of [StatsRepository], using `perch_logic`
/// for aggregation math.
class LocalStatsRepositoryImpl implements StatsRepository {
  const LocalStatsRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<List<CategorySpend>> categorySpend(int year, int month) async {
    try {
      if (month < 1 || month > 12) {
        throw PerchException(
          message: 'Month must be between 1 and 12.',
          code: logic.PerchErrorCode.invalidMonth.name,
        );
      }
      final start = DateTime.utc(year, month);
      final end = DateTime.utc(year, month + 1);
      final expenses = await MoneyTransaction.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) &
            t.type.equals(TransactionType.expense) &
            (t.date >= start) &
            (t.date < end),
      );
      final converter = await _store.converter();
      final spentByCategory = _store
          .guard(() => logic.monthTotals(expenses.asTxEntries, converter))
          .spentByCategory;
      if (spentByCategory.isEmpty) return [];

      final categories = await Category.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
      );
      final byId = {for (final c in categories) c.id!: c};
      final spends = <CategorySpend>[
        for (final entry in spentByCategory.entries)
          if (byId[entry.key] case final category?)
            CategorySpend(category: category, spentBaseMinor: entry.value),
      ];
      spends.sort((a, b) => b.spentBaseMinor.compareTo(a.spentBaseMinor));
      return spends;
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<List<CashflowPoint>> cashflow(
    int year,
    int month, {
    int months = 6,
  }) async {
    try {
      if (month < 1 || month > 12) {
        throw PerchException(
          message: 'Month must be between 1 and 12.',
          code: logic.PerchErrorCode.invalidMonth.name,
        );
      }
      final span = months.clamp(1, 24);
      final start = DateTime.utc(year, month - span + 1);
      final end = DateTime.utc(year, month + 1);
      final transactions = await MoneyTransaction.db.find(
        _store.session,
        where: (t) =>
            t.deletedAt.equals(null) & (t.date >= start) & (t.date < end),
      );
      final converter = await _store.converter();

      final buckets = _store.guard(
        () => logic.cashflowBuckets(
          year: year,
          month: month,
          span: span,
          transactions: transactions.asTxEntries,
          converter: converter,
        ),
      );
      return [
        for (final bucket in buckets)
          CashflowPoint(
            year: bucket.year,
            month: bucket.month,
            incomeBaseMinor: bucket.incomeBaseMinor,
            expenseBaseMinor: bucket.expenseBaseMinor,
          ),
      ];
    } catch (e) {
      throw failureFrom(e);
    }
  }
}
