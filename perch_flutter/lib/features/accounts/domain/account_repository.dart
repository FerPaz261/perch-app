import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for the user's accounts and their server-computed balances.
/// Presentation depends only on this interface; the implementation in
/// `data/` wraps the generated Serverpod client.
abstract interface class AccountRepository {
  /// Live accounts with balances in their own currency and in the user's
  /// base currency. [includeArchived] adds archived accounts at the end.
  Future<List<AccountWithBalance>> listWithBalances({
    required bool includeArchived,
  });

  Future<Account> createAccount({
    required String name,
    required AccountType type,
    required String currency,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
  });

  /// The currency is fixed after creation (transactions denormalize it).
  Future<Account> updateAccount({
    required UuidValue id,
    required String name,
    required AccountType type,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
    required bool archived,
  });

  /// Soft-deletes the account and the entries it owns; transfers received
  /// by other accounts are kept.
  Future<void> deleteAccount(UuidValue id);
}
