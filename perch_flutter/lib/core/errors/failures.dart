import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../strings/app_strings.dart';

/// Domain-level error surfaced to the UI. Repositories catch transport and
/// server exceptions and translate them into one of these, so presentation
/// never depends on Serverpod types.
sealed class Failure {
  const Failure(this.message);

  /// User-presentable message (from [AppStrings]).
  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure() : super(AppStrings.errorNetwork);
}

final class ServerFailure extends Failure {
  const ServerFailure() : super(AppStrings.errorServer);
}

final class AuthFailure extends Failure {
  const AuthFailure() : super(AppStrings.errorAuth);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure() : super(AppStrings.errorUnexpected);
}

/// Maps any thrown object to a [Failure].
Failure failureFrom(Object error) {
  // Server-side business/validation errors arrive with a user-facing message.
  if (error is PerchException) return ValidationFailure(error.message);
  if (error is ServerpodClientUnauthorized ||
      error is ServerpodClientForbidden) {
    return const AuthFailure();
  }
  // Socket errors, timeouts and refused connections. Must precede the
  // catch-all below: it is also a ServerpodClientException.
  if (error is ServerpodClientNetworkException) return const NetworkFailure();
  if (error is ServerpodClientException) return const ServerFailure();
  if (error is Failure) return error;
  return const UnexpectedFailure();
}
