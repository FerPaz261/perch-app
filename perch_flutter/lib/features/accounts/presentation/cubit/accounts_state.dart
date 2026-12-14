import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

sealed class AccountsState extends Equatable {
  const AccountsState();

  @override
  List<Object?> get props => [];
}

final class AccountsLoading extends AccountsState {
  const AccountsLoading();
}

final class AccountsError extends AccountsState {
  const AccountsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class AccountsLoaded extends AccountsState {
  const AccountsLoaded(this.accounts);

  /// All accounts, live first (server order), archived included.
  final List<AccountWithBalance> accounts;

  List<AccountWithBalance> get active => [
    for (final a in accounts)
      if (!a.account.archived) a,
  ];

  List<AccountWithBalance> get archived => [
    for (final a in accounts)
      if (a.account.archived) a,
  ];

  /// Net worth across every account (archived included — the money still
  /// exists), in the user's base currency minor units.
  int get totalBaseMinor =>
      accounts.fold(0, (sum, a) => sum + a.balanceBaseMinor);

  @override
  List<Object?> get props => [accounts];
}
