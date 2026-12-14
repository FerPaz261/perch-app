import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart' show UuidValue;

import '../../../../core/errors/failures.dart';
import '../../../../core/strings/app_strings.dart';
import '../../domain/auth_repository.dart';
import '../../domain/credentials.dart';

/// The steps of an email code flow, in order.
enum EmailCodeStep { email, code, password }

/// One step of creating an account or resetting a password. Each step has a
/// single field, so one [fieldError] is enough.
final class EmailCodeState extends Equatable {
  const EmailCodeState({
    required this.flow,
    this.step = EmailCodeStep.email,
    this.email = '',
    this.busy = false,
    this.fieldError,
    this.problem,
    this.codesResent = 0,
    this.signedIn = false,
  });

  final EmailCodeFlow flow;
  final EmailCodeStep step;

  /// The email the code was sent to (before that, what was typed).
  final String email;
  final bool busy;

  /// The current step's field error, shown under the field.
  final String? fieldError;

  /// What the server said, shown above the button.
  final String? problem;

  /// Goes up each time a new code is sent, so the screen can confirm it.
  final int codesResent;

  /// The last step went through and the device is signed in.
  final bool signedIn;

  EmailCodeState _copy({
    EmailCodeStep? step,
    String? email,
    bool busy = false,
    String? fieldError,
    String? problem,
    int? codesResent,
    bool signedIn = false,
  }) => EmailCodeState(
    flow: flow,
    step: step ?? this.step,
    email: email ?? this.email,
    busy: busy,
    fieldError: fieldError,
    problem: problem,
    codesResent: codesResent ?? this.codesResent,
    signedIn: signedIn,
  );

  @override
  List<Object?> get props => [
    flow,
    step,
    email,
    busy,
    fieldError,
    problem,
    codesResent,
    signedIn,
  ];
}

/// Creating an account or resetting a password: email, then the code, then
/// the password, which also signs in.
class EmailCodeCubit extends Cubit<EmailCodeState> {
  EmailCodeCubit(this._auth, EmailCodeFlow flow, {String email = ''})
    : super(EmailCodeState(flow: flow, email: email.trim()));

  final AuthRepository _auth;
  UuidValue? _requestId;
  String? _token;

  Future<void> sendCode(String email) async {
    final trimmed = email.trim();
    if (!Credentials.plausibleEmail(trimmed)) {
      return _invalid(AppStrings.authEmailInvalid);
    }
    await _run(() async {
      _requestId = await _auth.requestCode(state.flow, email: trimmed);
      return state._copy(step: EmailCodeStep.code, email: trimmed);
    });
  }

  /// Asks for another code for the same email.
  Future<void> sendNewCode() => _run(() async {
    _requestId = await _auth.requestCode(state.flow, email: state.email);
    return state._copy(codesResent: state.codesResent + 1);
  });

  Future<void> checkCode(String code) async {
    final trimmed = code.trim();
    final requestId = _requestId;
    if (requestId == null) return;
    if (trimmed.isEmpty) return _invalid(AppStrings.authCodeMissing);
    await _run(() async {
      _token = await _auth.verifyCode(
        state.flow,
        requestId: requestId,
        code: trimmed,
      );
      return state._copy(step: EmailCodeStep.password);
    });
  }

  Future<void> savePassword(String password) async {
    final token = _token;
    if (token == null) return;
    if (!Credentials.acceptablePassword(password)) {
      return _invalid(AppStrings.authPasswordTooWeak);
    }
    await _run(() async {
      await _auth.setPassword(
        state.flow,
        token: token,
        email: state.email,
        password: password,
      );
      return state._copy(signedIn: true);
    });
  }

  /// One step back. False on the first step, where the screen closes.
  bool back() {
    if (state.busy || state.step == EmailCodeStep.email) return false;
    emit(state._copy(step: EmailCodeStep.values[state.step.index - 1]));
    return true;
  }

  void _invalid(String message) => emit(state._copy(fieldError: message));

  /// Runs one server call at a time; [call] returns the state it leads to.
  Future<void> _run(Future<EmailCodeState> Function() call) async {
    if (state.busy) return;
    emit(state._copy(busy: true));
    try {
      final next = await call();
      if (!isClosed) emit(next);
    } on Failure catch (f) {
      if (!isClosed) emit(state._copy(problem: f.message));
    }
  }
}
