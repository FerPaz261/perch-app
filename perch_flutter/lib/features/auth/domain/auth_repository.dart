import 'package:perch_client/perch_client.dart' show UuidValue;

/// The two flows that prove an email with a code before setting a password.
enum EmailCodeFlow { createAccount, resetPassword }

/// Email sign-in against the server. Presentation depends only on this
/// interface; the implementation in `data/` wraps the Serverpod client.
///
/// Every method throws a `Failure` (see `core/errors/failures.dart`) with a
/// message ready to show. A successful sign-in is announced by the app's auth
/// state changing (`client.auth.authInfoListenable`), not by a return value.
abstract interface class AuthRepository {
  /// Logs in and signs this device in.
  Future<void> logIn({required String email, required String password});

  /// Asks the server to send a code for [flow] to [email]. Returns the
  /// request the code is checked against. The server answers the same
  /// whether or not [email] has an account, so this reveals nothing about
  /// who is registered.
  Future<UuidValue> requestCode(EmailCodeFlow flow, {required String email});

  /// Checks [code]. Returns the token that allows setting the password.
  Future<String> verifyCode(
    EmailCodeFlow flow, {
    required UuidValue requestId,
    required String code,
  });

  /// Sets the password with the token from [verifyCode], then signs this
  /// device in with the new account or the new password.
  Future<void> setPassword(
    EmailCodeFlow flow, {
    required String token,
    required String email,
    required String password,
  });
}
