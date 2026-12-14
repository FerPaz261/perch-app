import 'package:material_ui/material_ui.dart';

import '../../../../core/strings/app_strings.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/primary_button.dart';

/// Maximum width for sign-in and account forms.
const double authFormMaxWidth = 420;

/// Outlined text field for authentication forms: 1dp `outline` at rest,
/// 1.5dp ink when focused, and 1.5dp `error` with an inline error message.
class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.controller,
    required this.icon,
    required this.label,
    this.focusNode,
    this.error,
    this.helper,
    this.keyboardType,
    this.autofillHints,
    this.textInputAction,
    this.onSubmitted,
    this.obscure = false,
    this.onToggleObscure,
    this.enabled = true,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final IconData icon;
  final String label;
  final String? error;
  final String? helper;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;

  /// Hides the text, with a show/hide button when [onToggleObscure] is set.
  final bool obscure;
  final VoidCallback? onToggleObscure;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final toggle = onToggleObscure;
    final message = error;
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: PerchRadius.mdAll,
      borderSide: BorderSide(color: color, width: width),
    );
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      keyboardType: keyboardType,
      autofillHints: autofillHints,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      obscureText: obscure,
      autocorrect: false,
      enableSuggestions: !obscure && keyboardType != TextInputType.emailAddress,
      decoration: InputDecoration(
        filled: false,
        prefixIcon: Icon(icon),
        labelText: label,
        helperText: helper,
        helperMaxLines: 2,
        error: message == null
            ? null
            : Text.rich(
                TextSpan(
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.only(right: PerchSpace.xs),
                        child: Icon(
                          Icons.error_outline,
                          size: 16,
                          color: scheme.error,
                        ),
                      ),
                    ),
                    TextSpan(text: message),
                  ],
                ),
                style: text.bodySmall?.copyWith(color: scheme.error),
              ),
        border: border(scheme.outline, 1),
        enabledBorder: border(scheme.outline, 1),
        disabledBorder: border(scheme.outlineVariant, 1),
        focusedBorder: border(scheme.onSurface, 1.5),
        errorBorder: border(scheme.error, 1.5),
        focusedErrorBorder: border(scheme.error, 1.5),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (states) => TextStyle(
            color: states.contains(WidgetState.error)
                ? scheme.error
                : scheme.onSurface,
          ),
        ),
        suffixIcon: toggle == null
            ? null
            : IconButton(
                tooltip: obscure
                    ? AppStrings.authShowPassword
                    : AppStrings.authHidePassword,
                onPressed: toggle,
                icon: Icon(
                  obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
      ),
    );
  }
}

/// What the server said, between the fields and the button: inline `error`
/// text with an icon, never a tinted panel. Announced to screen readers as
/// it appears.
class AuthProblem extends StatelessWidget {
  const AuthProblem({super.key, required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final m = message;
    if (m == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: PerchSpace.lg),
      child: Semantics(
        liveRegion: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline, size: 20, color: scheme.error),
            const SizedBox(width: PerchSpace.sm),
            Expanded(
              child: Text(
                m,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: scheme.error),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-width primary submit button; disabled while [busy] is true.
class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({
    super.key,
    required this.label,
    required this.busy,
    required this.onPressed,
  });

  final String label;
  final bool busy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      expand: true,
      onPressed: busy ? null : onPressed,
      child: Text(label),
    );
  }
}

/// A form screen's intro: a line that says what to do, in
/// `onSurfaceVariant`.
class AuthIntro extends StatelessWidget {
  const AuthIntro(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
