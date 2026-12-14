import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/strings/app_strings.dart';
import '../../domain/auth_repository.dart';
import '../cubit/log_in_cubit.dart';
import '../email_code_screen.dart';
import 'auth_form_parts.dart';
import '../../../../core/theme/tokens.dart';

/// Email and password, one Log in button, the way into a password reset,
/// and the way into creating an account. Sits inside the caller's scroll
/// view.
///
/// [onSignedIn] runs once this device is signed in, whichever way it got
/// there. Callers that gate on the app's auth state can leave it out.
class LogInForm extends StatelessWidget {
  const LogInForm({super.key, this.onSignedIn});

  final VoidCallback? onSignedIn;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LogInCubit(context.read<AuthRepository>()),
      child: _LogInFields(onSignedIn: onSignedIn),
    );
  }
}

class _LogInFields extends StatefulWidget {
  const _LogInFields({this.onSignedIn});

  final VoidCallback? onSignedIn;

  @override
  State<_LogInFields> createState() => _LogInFieldsState();
}

class _LogInFieldsState extends State<_LogInFields> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _logIn() async {
    final ok = await context.read<LogInCubit>().logIn(
      email: _email.text,
      password: _password.text,
    );
    if (!ok) return;
    // Lets the platform offer to save the password.
    TextInput.finishAutofillContext();
    // Behind an auth gate, signing in may already have replaced this form.
    if (mounted) widget.onSignedIn?.call();
  }

  Future<void> _openFlow(EmailCodeFlow flow) async {
    final signedIn = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EmailCodeScreen(flow: flow, email: _email.text),
      ),
    );
    if (signedIn == true && mounted) widget.onSignedIn?.call();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return BlocBuilder<LogInCubit, LogInState>(
      builder: (context, state) => AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthField(
              controller: _email,
              icon: Icons.mail_outline,
              label: AppStrings.authEmail,
              error: state.emailError,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => _passwordFocus.requestFocus(),
            ),
            const SizedBox(height: PerchSpace.lg),
            AuthField(
              controller: _password,
              focusNode: _passwordFocus,
              icon: Icons.lock_outline,
              label: AppStrings.authPassword,
              error: state.passwordError,
              obscure: _obscure,
              onToggleObscure: () => setState(() => _obscure = !_obscure),
              autofillHints: const [AutofillHints.password],
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _logIn(),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: state.busy
                    ? null
                    : () => _openFlow(EmailCodeFlow.resetPassword),
                child: const Text(AppStrings.authForgotPassword),
              ),
            ),
            AuthProblem(message: state.problem),
            const SizedBox(height: PerchSpace.xl),
            AuthSubmitButton(
              label: AppStrings.authLogIn,
              busy: state.busy,
              onPressed: _logIn,
            ),
            const SizedBox(height: PerchSpace.xl),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  AppStrings.authNoAccount,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                TextButton(
                  onPressed: state.busy
                      ? null
                      : () => _openFlow(EmailCodeFlow.createAccount),
                  child: const Text(AppStrings.authCreateAccount),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
