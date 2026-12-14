import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import '../../../core/local/local_store.dart';

/// Applies one confirmed/posted/skipped occurrence: advances the due date
/// and deactivates the rule once it passes its end date.
RecurringRule advancedLocalRule(RecurringRule rule) {
  final advanced = logic.advanceOccurrence(
    nextDueDate: rule.nextDueDate,
    frequency: logic.Frequency.values.byName(rule.frequency.name),
    active: rule.active,
    endDate: rule.endDate,
  );
  return rule.copyWith(
    nextDueDate: advanced.nextDueDate,
    active: advanced.active,
    updatedAt: DateTime.now().toUtc(),
  );
}

/// Posts the rule's due occurrence as a ledger entry and advances the rule
/// atomically, journaling both rows for sync. [amountMinor] overrides the
/// rule's stored amount for this occurrence (e.g. a foreign-priced rule's
/// actual charge) and becomes the new stored amount going forward.
Future<RecurringRule> postLocalOccurrence(
  LocalStore store,
  RecurringRule rule,
  Account account, {
  int? amountMinor,
}) {
  final postedAmount = amountMinor ?? rule.amountMinor;
  return store.session.db.transaction((transaction) async {
    final posted = await MoneyTransaction.db.insertRow(
      store.session,
      MoneyTransaction(
        accountId: rule.accountId,
        type: rule.type,
        amountMinor: postedAmount,
        currency: account.currency,
        categoryId: rule.categoryId,
        date: rule.nextDueDate,
        note: rule.description,
        recurringRuleId: rule.id,
      ),
      transaction: transaction,
    );
    await store.journal(transaction, MoneyTransaction.t.tableName, posted.id!);
    final updated = await RecurringRule.db.updateRow(
      store.session,
      advancedLocalRule(rule.copyWith(amountMinor: postedAmount)),
      transaction: transaction,
    );
    await store.journal(transaction, RecurringRule.t.tableName, updated.id!);
    return updated;
  });
}

/// Posts every due `autoPost` rule on app launch/resume, catching up missed
/// periods one by one. Only run in local-only (guest) mode: in synced mode
/// the sync service handles scheduled auto-posting to avoid duplicate entries.
Future<void> runLocalRecurringCatchUp(LocalStore store) async {
  final now = DateTime.now().toUtc();
  final dueRules = await RecurringRule.db.find(
    store.session,
    where: (t) =>
        t.deletedAt.equals(null) &
        t.active.equals(true) &
        t.autoPost.equals(true) &
        (t.nextDueDate <= now),
  );

  for (final dueRule in dueRules) {
    final account = await Account.db.findFirstRow(
      store.session,
      where: (t) => t.id.equals(dueRule.accountId) & t.deletedAt.equals(null),
    );
    if (account == null) {
      // The account is gone; switch the rule off instead of failing.
      await store.session.db.transaction((transaction) async {
        final updated = await RecurringRule.db.updateRow(
          store.session,
          dueRule.copyWith(active: false, updatedAt: now),
          transaction: transaction,
        );
        await store.journal(
          transaction,
          RecurringRule.t.tableName,
          updated.id!,
        );
      });
      continue;
    }
    var rule = dueRule;
    // Catch up missed periods (bounded so a corrupt date can't spin).
    var guard = 0;
    while (rule.active && !rule.nextDueDate.isAfter(now) && guard < 120) {
      guard++;
      rule = await postLocalOccurrence(store, rule, account);
    }
  }
}
