import 'package:perch_client/perch_client.dart'
    show Client, ServerpodClientNetworkException, UuidValue;
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    show
        EmailAccountLoginException,
        EmailAccountLoginExceptionReason,
        EmailAccountPasswordResetException,
        EmailAccountPasswordResetExceptionReason,
        EmailAccountRequestException,
        EmailAccountRequestExceptionReason;

import '../../../core/errors/failures.dart';
import '../../../core/strings/app_strings.dart';
import '../domain/auth_repository.dart';

/// [AuthRepository] against the server's `emailIdp` endpoint. Unlike the
/// local-first repositories, this one always talks to the server: an
/// account lives there.
class ServerpodAuthRepository implements AuthRepository {
  ServerpodAuthRepository(this._client);

  final Client _client;

  @override
  Future<void> logIn({required String email, required String password}) =>
      _guard(() async {
        final success = await _client.emailIdp.login(
          email: email,
          password: password,
        );
        await _client.auth.updateSignedInUser(success);
      });

  @override
  Future<UuidValue> requestCode(EmailCodeFlow flow, {required String email}) =>
      _guard(
        () => switch (flow) {
          EmailCodeFlow.createAccount => _client.emailIdp.startRegistration(
            email: email,
          ),
          EmailCodeFlow.resetPassword => _client.emailIdp.startPasswordReset(
            email: email,
          ),
        },
      );

  @override
  Future<String> verifyCode(
    EmailCodeFlow flow, {
    required UuidValue requestId,
    required String code,
  }) => _guard(
    () => switch (flow) {
      EmailCodeFlow.createAccount => _client.emailIdp.verifyRegistrationCode(
        accountRequestId: requestId,
        verificationCode: code,
      ),
      EmailCodeFlow.resetPassword => _client.emailIdp.verifyPasswordResetCode(
        passwordResetRequestId: requestId,
        verificationCode: code,
      ),
    },
  );

  @override
  Future<void> setPassword(
    EmailCodeFlow flow, {
    required String token,
    required String email,
    required String password,
  }) => _guard(() async {
    switch (flow) {
      case EmailCodeFlow.createAccount:
        final success = await _client.emailIdp.finishRegistration(
          registrationToken: token,
          password: password,
        );
        await _client.auth.updateSignedInUser(success);
      case EmailCodeFlow.resetPassword:
        await _client.emailIdp.finishPasswordReset(
          finishPasswordResetToken: token,
          newPassword: password,
        );
        // Resetting doesn't sign in by itself: log in with the new password.
        final success = await _client.emailIdp.login(
          email: email,
          password: password,
        );
        await _client.auth.updateSignedInUser(success);
    }
  });

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (e) {
      throw _failureFrom(e);
    }
  }
}

/// Words what went wrong. A wrong code while creating an account may mean
/// the email already has one (the server can't say so without revealing who
/// is registered), so that case points to logging in. Only registration
/// throws [EmailAccountRequestException], so it gets its own wording.
Failure _failureFrom(Object error) {
  String? message = switch (error) {
    EmailAccountLoginException(:final reason) => switch (reason) {
      EmailAccountLoginExceptionReason.invalidCredentials =>
        AppStrings.authWrongCredentials,
      EmailAccountLoginExceptionReason.tooManyAttempts =>
        AppStrings.authTooManyAttempts,
      _ => null,
    },
    EmailAccountRequestException(:final reason) => switch (reason) {
      EmailAccountRequestExceptionReason.invalid =>
        AppStrings.createAccountCodeWrong,
      EmailAccountRequestExceptionReason.expired => AppStrings.authCodeExpired,
      EmailAccountRequestExceptionReason.policyViolation =>
        AppStrings.authPasswordRejected,
      EmailAccountRequestExceptionReason.tooManyAttempts =>
        AppStrings.authTooManyAttempts,
      _ => null,
    },
    EmailAccountPasswordResetException(:final reason) => switch (reason) {
      EmailAccountPasswordResetExceptionReason.invalid =>
        AppStrings.authCodeWrong,
      EmailAccountPasswordResetExceptionReason.expired =>
        AppStrings.authCodeExpired,
      EmailAccountPasswordResetExceptionReason.policyViolation =>
        AppStrings.authPasswordRejected,
      EmailAccountPasswordResetExceptionReason.tooManyAttempts =>
        AppStrings.authTooManyAttempts,
      _ => null,
    },
    _ => null,
  };
  if (message != null) return ValidationFailure(message);
  if (error is ServerpodClientNetworkException) return const NetworkFailure();
  return failureFrom(error);
}
