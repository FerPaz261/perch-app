import 'package:flutter_test/flutter_test.dart';
import 'package:perch_client/perch_client.dart' show UuidValue;
import 'package:perch_flutter/core/errors/failures.dart';
import 'package:perch_flutter/core/strings/app_strings.dart';
import 'package:perch_flutter/features/auth/domain/auth_repository.dart';
import 'package:perch_flutter/features/auth/presentation/cubit/email_code_cubit.dart';
import 'package:perch_flutter/features/auth/presentation/cubit/log_in_cubit.dart';

/// Records calls and fails on demand.
class _FakeAuth implements AuthRepository {
  final calls = <String>[];
  Failure? failNext;
  final requestId = UuidValue.fromString(
    '0190a4f4-0000-7000-8000-000000000001',
  );

  Future<T> _answer<T>(String call, T value) async {
    calls.add(call);
    final f = failNext;
    failNext = null;
    if (f != null) throw f;
    return value;
  }

  @override
  Future<void> logIn({required String email, required String password}) =>
      _answer('logIn $email', null);

  @override
  Future<UuidValue> requestCode(EmailCodeFlow flow, {required String email}) =>
      _answer('requestCode ${flow.name} $email', requestId);

  @override
  Future<String> verifyCode(
    EmailCodeFlow flow, {
    required UuidValue requestId,
    required String code,
  }) => _answer('verifyCode ${flow.name} $code', 'token');

  @override
  Future<void> setPassword(
    EmailCodeFlow flow, {
    required String token,
    required String email,
    required String password,
  }) => _answer('setPassword ${flow.name} $token $email', null);
}

void main() {
  group('LogInCubit', () {
    test('flags both fields without calling the server', () async {
      final auth = _FakeAuth();
      final cubit = LogInCubit(auth);
      expect(await cubit.logIn(email: 'nope', password: ''), isFalse);
      expect(cubit.state.emailError, AppStrings.authEmailInvalid);
      expect(cubit.state.passwordError, AppStrings.authPasswordMissing);
      expect(auth.calls, isEmpty);
    });

    test('logs in with the trimmed email', () async {
      final auth = _FakeAuth();
      final cubit = LogInCubit(auth);
      expect(
        await cubit.logIn(email: '  fer@perch.app ', password: 'secret'),
        isTrue,
      );
      expect(auth.calls, ['logIn fer@perch.app']);
      expect(cubit.state, const LogInState());
    });

    test("shows the server's message and stops being busy", () async {
      final auth = _FakeAuth()
        ..failNext = const ValidationFailure(AppStrings.authWrongCredentials);
      final cubit = LogInCubit(auth);
      expect(
        await cubit.logIn(email: 'fer@perch.app', password: 'x'),
        isFalse,
      );
      expect(cubit.state.problem, AppStrings.authWrongCredentials);
      expect(cubit.state.busy, isFalse);
    });
  });

  group('EmailCodeCubit', () {
    test('creates an account: email, code, password, signed in', () async {
      final auth = _FakeAuth();
      final cubit = EmailCodeCubit(auth, EmailCodeFlow.createAccount);

      await cubit.sendCode(' fer@perch.app ');
      expect(cubit.state.step, EmailCodeStep.code);
      expect(cubit.state.email, 'fer@perch.app');

      await cubit.checkCode(' 123456 ');
      expect(cubit.state.step, EmailCodeStep.password);

      await cubit.savePassword('long enough');
      expect(cubit.state.signedIn, isTrue);
      expect(auth.calls, [
        'requestCode createAccount fer@perch.app',
        'verifyCode createAccount 123456',
        'setPassword createAccount token fer@perch.app',
      ]);
    });

    test('rejects a short password before calling the server', () async {
      final auth = _FakeAuth();
      final cubit = EmailCodeCubit(auth, EmailCodeFlow.resetPassword);
      await cubit.sendCode('fer@perch.app');
      await cubit.checkCode('123456');
      auth.calls.clear();

      await cubit.savePassword('short');
      expect(cubit.state.fieldError, AppStrings.authPasswordTooWeak);
      await cubit.savePassword(' padded password ');
      expect(cubit.state.fieldError, AppStrings.authPasswordTooWeak);
      expect(auth.calls, isEmpty);
    });

    test('a wrong code keeps the step and shows why', () async {
      final auth = _FakeAuth();
      final cubit = EmailCodeCubit(auth, EmailCodeFlow.resetPassword);
      await cubit.sendCode('fer@perch.app');
      auth.failNext = const ValidationFailure(AppStrings.authCodeWrong);

      await cubit.checkCode('000000');
      expect(cubit.state.step, EmailCodeStep.code);
      expect(cubit.state.problem, AppStrings.authCodeWrong);
      expect(cubit.state.busy, isFalse);
    });

    test('back steps back, and refuses on the first step', () async {
      final cubit = EmailCodeCubit(_FakeAuth(), EmailCodeFlow.createAccount);
      expect(cubit.back(), isFalse);
      await cubit.sendCode('fer@perch.app');
      expect(cubit.back(), isTrue);
      expect(cubit.state.step, EmailCodeStep.email);
    });

    test('sending a new code is counted for the screen to confirm', () async {
      final auth = _FakeAuth();
      final cubit = EmailCodeCubit(auth, EmailCodeFlow.createAccount);
      await cubit.sendCode('fer@perch.app');
      await cubit.sendNewCode();
      expect(cubit.state.codesResent, 1);
      expect(auth.calls.last, 'requestCode createAccount fer@perch.app');
    });
  });
}
