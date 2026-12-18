import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

sealed class AccountFormState extends Equatable {
  const AccountFormState();

  @override
  List<Object?> get props => [];
}

final class AccountFormIdle extends AccountFormState {
  const AccountFormIdle();
}

final class AccountFormSubmitting extends AccountFormState {
  const AccountFormSubmitting();
}

/// Create or update succeeded; the form closes and lists refresh.
final class AccountFormSaved extends AccountFormState {
  const AccountFormSaved(this.account);

  final Account account;

  @override
  List<Object?> get props => [account];
}

final class AccountFormDeleted extends AccountFormState {
  const AccountFormDeleted();
}

final class AccountFormError extends AccountFormState {
  const AccountFormError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
