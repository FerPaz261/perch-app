import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../domain/account_repository.dart';
import 'account_form_state.dart';

/// Submits the account form: create, update, or delete one account.
class AccountFormCubit extends Cubit<AccountFormState> {
  AccountFormCubit(this._accounts) : super(const AccountFormIdle());

  final AccountRepository _accounts;

  Future<void> create({
    required String name,
    required AccountType type,
    required String currency,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
  }) async {
    emit(const AccountFormSubmitting());
    try {
      final account = await _accounts.createAccount(
        name: name,
        type: type,
        currency: currency,
        openingBalanceMinor: openingBalanceMinor,
        openingDate: openingDate,
        iconId: iconId,
        colorIndex: colorIndex,
      );
      emit(AccountFormSaved(account));
    } on Failure catch (f) {
      emit(AccountFormError(f.message));
    }
  }

  Future<void> update({
    required UuidValue id,
    required String name,
    required AccountType type,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
    required bool archived,
  }) async {
    emit(const AccountFormSubmitting());
    try {
      final account = await _accounts.updateAccount(
        id: id,
        name: name,
        type: type,
        openingBalanceMinor: openingBalanceMinor,
        openingDate: openingDate,
        iconId: iconId,
        colorIndex: colorIndex,
        archived: archived,
      );
      emit(AccountFormSaved(account));
    } on Failure catch (f) {
      emit(AccountFormError(f.message));
    }
  }

  Future<void> delete(UuidValue id) async {
    emit(const AccountFormSubmitting());
    try {
      await _accounts.deleteAccount(id);
      emit(const AccountFormDeleted());
    } on Failure catch (f) {
      emit(AccountFormError(f.message));
    }
  }
}
