import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/auth_repository.dart';
import '../../domain/credentials.dart';

/// The login form: field errors under their fields, what the server said
/// above the button, and whether a call is under way.
final class LogInState extends Equatable {
  const LogInState({
    this.busy = false,
    this.emailError,
    this.passwordError,
    this.problem,
  });

  final bool busy;
  final AuthErrorCode? emailError;
  final AuthErrorCode? passwordError;

  /// What the server said. Cleared on the next try.
  final Failure? problem;

  @override
  List<Object?> get props => [busy, emailError, passwordError, problem];
}

class LogInCubit extends Cubit<LogInState> {
  LogInCubit(this._auth) : super(const LogInState());

  final AuthRepository _auth;

  /// True once signed in. The app's auth state takes it from there, which
  /// may close this cubit before the call returns.
  Future<bool> logIn({required String email, required String password}) async {
    if (state.busy) return false;
    final trimmed = email.trim();
    final emailError = Credentials.plausibleEmail(trimmed)
        ? null
        : AuthErrorCode.emailInvalid;
    final passwordError = password.isEmpty
        ? AuthErrorCode.passwordMissing
        : null;
    if (emailError != null || passwordError != null) {
      emit(LogInState(emailError: emailError, passwordError: passwordError));
      return false;
    }
    emit(const LogInState(busy: true));
    try {
      await _auth.logIn(email: trimmed, password: password);
      _emit(const LogInState());
      return true;
    } on Failure catch (f) {
      _emit(LogInState(problem: f));
      return false;
    }
  }

  void _emit(LogInState next) {
    if (!isClosed) emit(next);
  }
}
