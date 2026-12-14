import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Inline field error: `error` icon + message under the field. Pass as
/// `InputDecoration(error: FieldError.of(message))`, which also applies the
/// theme's 1.5dp `error` border.
class FieldError extends StatelessWidget {
  const FieldError(this.message, {super.key});

  final String message;

  /// Null when there's no error, so it drops straight into
  /// `InputDecoration.error`.
  static Widget? of(String? message) =>
      message == null ? null : FieldError(message);

  /// For `TextFormField(errorBuilder: FieldError.builder)`, so validator
  /// messages get the same icon.
  static Widget builder(BuildContext context, String message) =>
      FieldError(message);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.error_outline, size: 16, color: scheme.error),
        const SizedBox(width: PerchSpace.xs),
        Flexible(
          child: Text(
            message,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: scheme.error),
          ),
        ),
      ],
    );
  }
}

/// Whole-form error shown inline above the primary action: `error` icon +
/// text without a tinted container panel. Announced to screen readers when
/// it appears.
class FormProblem extends StatelessWidget {
  const FormProblem(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, size: 20, color: scheme.error),
          const SizedBox(width: PerchSpace.sm),
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: scheme.error),
            ),
          ),
        ],
      ),
    );
  }
}
