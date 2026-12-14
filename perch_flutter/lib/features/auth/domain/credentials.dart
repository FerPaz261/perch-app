/// Client-side checks that catch a typo before asking the server. The server
/// stays the authority: it re-checks everything.
abstract final class Credentials {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// A loose shape check: something@something.something.
  static bool plausibleEmail(String email) => _email.hasMatch(email.trim());

  /// The server's password rule (Serverpod's default registration policy):
  /// at least 8 characters, with no spaces at either end.
  static bool acceptablePassword(String password) =>
      password.length >= 8 && password.trim() == password;
}
