import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/auth_repository.dart';
import 'cubit/email_code_cubit.dart';
import 'widgets/auth_form_parts.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';

/// Creating an account or resetting a password, as a pushed screen: email,
/// then the code, then the password. Back goes one step back and leaves
/// from the first. The last step signs in and pops with `true`.
class EmailCodeScreen extends StatelessWidget {
  const EmailCodeScreen({super.key, required this.flow, this.email = ''});

  final EmailCodeFlow flow;

  /// What was typed on the login form, to start from.
  final String email;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EmailCodeCubit(context.read<AuthRepository>(), flow, email: email),
      child: _EmailCodeView(email: email),
    );
  }
}

class _EmailCodeView extends StatefulWidget {
  const _EmailCodeView({required this.email});

  final String email;

  @override
  State<_EmailCodeView> createState() => _EmailCodeViewState();
}

class _EmailCodeViewState extends State<_EmailCodeView> {
  late final _email = TextEditingController(text: widget.email.trim());
  final _code = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  void _onChange(BuildContext context, EmailCodeState state) {
    if (state.signedIn) {
      // Lets the platform offer to save the new password.
      TextInput.finishAutofillContext();
      Navigator.of(context).pop(true);
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.authNewCodeSent)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<EmailCodeCubit>();
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return BlocConsumer<EmailCodeCubit, EmailCodeState>(
      listenWhen: (previous, current) =>
          (current.signedIn && !previous.signedIn) ||
          current.codesResent > previous.codesResent,
      listener: _onChange,
      builder: (context, state) => PopScope(
        canPop: state.step == EmailCodeStep.email && !state.busy,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) cubit.back();
        },
        child: Scaffold(
          appBar: AppBar(
            bottom: const ScrollHairline(),
            scrolledUnderElevation: 0,
            title: Text(switch (state.flow) {
              EmailCodeFlow.createAccount => l10n.createAccountTitle,
              EmailCodeFlow.resetPassword => l10n.resetPasswordTitle,
            }),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PerchSpace.xl),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: authFormMaxWidth,
                  ),
                  child: AnimatedSwitcher(
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 250),
                    child: KeyedSubtree(
                      key: ValueKey(state.step),
                      child: switch (state.step) {
                        EmailCodeStep.email => _emailStep(l10n, cubit, state),
                        EmailCodeStep.code => _codeStep(l10n, cubit, state),
                        EmailCodeStep.password => _passwordStep(
                          l10n,
                          cubit,
                          state,
                        ),
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _emailStep(
    AppLocalizations l10n,
    EmailCodeCubit cubit,
    EmailCodeState state,
  ) => _Step(
    intro: switch (state.flow) {
      EmailCodeFlow.createAccount => l10n.createAccountEmailIntro,
      EmailCodeFlow.resetPassword => l10n.resetPasswordEmailIntro,
    },
    problem: state.problem?.localize(l10n),
    fields: [
      AuthField(
        controller: _email,
        icon: Icons.mail_outline,
        label: l10n.authEmail,
        error: state.fieldError?.localize(l10n),
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => cubit.sendCode(_email.text),
      ),
    ],
    button: AuthSubmitButton(
      label: l10n.authSendCode,
      busy: state.busy,
      onPressed: () => cubit.sendCode(_email.text),
    ),
  );

  Widget _codeStep(
    AppLocalizations l10n,
    EmailCodeCubit cubit,
    EmailCodeState state,
  ) => _Step(
    intro: l10n.authCodeIntro(state.email),
    problem: state.problem?.localize(l10n),
    fields: [
      AuthField(
        controller: _code,
        icon: Icons.pin_outlined,
        label: l10n.authCode,
        error: state.fieldError?.localize(l10n),
        keyboardType: TextInputType.visiblePassword,
        autofillHints: const [AutofillHints.oneTimeCode],
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => cubit.checkCode(_code.text),
      ),
    ],
    button: AuthSubmitButton(
      label: l10n.authCheckCode,
      busy: state.busy,
      onPressed: () => cubit.checkCode(_code.text),
    ),
    footer: TextButton(
      onPressed: state.busy ? null : cubit.sendNewCode,
      child: Text(l10n.authSendNewCode),
    ),
  );

  Widget _passwordStep(
    AppLocalizations l10n,
    EmailCodeCubit cubit,
    EmailCodeState state,
  ) {
    final create = state.flow == EmailCodeFlow.createAccount;
    return _Step(
      intro: create
          ? l10n.createAccountPasswordIntro
          : l10n.resetPasswordNewIntro,
      problem: state.problem?.localize(l10n),
      fields: [
        AutofillGroup(
          child: AuthField(
            controller: _password,
            icon: Icons.lock_outline,
            label: create ? l10n.authPassword : l10n.authNewPassword,
            helper: l10n.authPasswordRule,
            error: state.fieldError?.localize(l10n),
            obscure: _obscure,
            onToggleObscure: () => setState(() => _obscure = !_obscure),
            autofillHints: const [AutofillHints.newPassword],
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => cubit.savePassword(_password.text),
          ),
        ),
      ],
      button: AuthSubmitButton(
        label: create ? l10n.createAccountFinish : l10n.resetPasswordFinish,
        busy: state.busy,
        onPressed: () => cubit.savePassword(_password.text),
      ),
    );
  }
}

/// One step: a line saying what to do, its field, what the server said,
/// then the button and an optional quiet action under it.
class _Step extends StatelessWidget {
  const _Step({
    required this.intro,
    required this.fields,
    required this.problem,
    required this.button,
    this.footer,
  });

  final String intro;
  final List<Widget> fields;
  final String? problem;
  final Widget button;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final footer = this.footer;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthIntro(intro),
        const SizedBox(height: PerchSpace.xl),
        ...fields,
        AuthProblem(message: problem),
        const SizedBox(height: PerchSpace.xl),
        button,
        if (footer != null) ...[
          const SizedBox(height: PerchSpace.sm),
          Center(child: footer),
        ],
      ],
    );
  }
}
