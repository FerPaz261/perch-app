import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for ledger entries: month listing (the unit of thought),
/// create/update/delete including transfers, and recent-category hints.
abstract interface class TransactionRepository {
  /// One month of entries, newest first, with income/expense totals in the
  /// user's base currency. [accountId] matches entries the account owns and
  /// incoming transfers.
  Future<MonthActivity> listMonth(
    int year,
    int month, {
    UuidValue? accountId,
    UuidValue? categoryId,
    TransactionType? type,
    String? search,
  });

  /// [counterAmountMinor] is required only for cross-currency transfers:
  /// the amount that arrives in the destination account's currency.
  Future<MoneyTransaction> createTransaction({
    required UuidValue accountId,
    required TransactionType type,
    required int amountMinor,
    required DateTime date,
    UuidValue? categoryId,
    UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
    UuidValue? projectId,
  });

  Future<MoneyTransaction> updateTransaction({
    required UuidValue id,
    required UuidValue accountId,
    required TransactionType type,
    required int amountMinor,
    required DateTime date,
    UuidValue? categoryId,
    UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
    UuidValue? projectId,
  });

  Future<void> deleteTransaction(UuidValue id);

  /// Ids of the most recently used categories, for recents-first chips.
  Future<List<UuidValue>> recentCategoryIds({int limit});
}
