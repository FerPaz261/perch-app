import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for recurring rules and their due occurrences.
abstract interface class RecurringRepository {
  /// Every live rule, soonest due first.
  Future<List<RecurringRule>> list();

  /// Manual rules ready to confirm.
  Future<List<RecurringRule>> due();

  Future<RecurringRule> createRule({
    required UuidValue accountId,
    UuidValue? categoryId,
    required TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
  });

  Future<RecurringRule> updateRule({
    required UuidValue id,
    required UuidValue accountId,
    UuidValue? categoryId,
    required TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
    required bool active,
  });

  Future<void> deleteRule(UuidValue id);

  /// Posts the due occurrence and advances the rule. [amountMinor] overrides
  /// the rule's stored amount for this occurrence only — the day's actual
  /// charge for a foreign-priced rule, typed in by hand.
  Future<RecurringRule> confirm(UuidValue id, {int? amountMinor});

  /// Advances past the due occurrence without posting.
  Future<RecurringRule> skip(UuidValue id);
}
