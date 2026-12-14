import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/account_repository.dart';
import 'accounts_state.dart';

/// Loads the account list (with balances) for the Accounts screen.
class AccountsCubit extends Cubit<AccountsState> {
  AccountsCubit(this._accounts) : super(const AccountsLoading());

  final AccountRepository _accounts;

  Future<void> load() async {
    emit(const AccountsLoading());
    await refresh();
  }

  /// Re-fetches without dropping to the loading state when data is already
  /// on screen (post-edit refreshes stay calm).
  Future<void> refresh() async {
    try {
      final accounts = await _accounts.listWithBalances(
        includeArchived: true,
      );
      emit(AccountsLoaded(accounts));
    } on Failure catch (f) {
      if (state is! AccountsLoaded) emit(AccountsError(f.message));
    }
  }
}
