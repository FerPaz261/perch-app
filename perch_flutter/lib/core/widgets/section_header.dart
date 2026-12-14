import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Section header: `titleMedium` in `onSurface`, 24dp above and 8dp below,
/// aligned to the screen keyline, with an optional trailing text action.
class SectionHeader extends StatelessWidget {
  const SectionHeader(
    this.label, {
    super.key,
    this.actionLabel,
    this.onAction,
    this.quiet = false,
    this.first = false,
    this.inset = true,
  });

  final String label;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Secondary sections ("Not budgeted yet"): `onSurfaceVariant`.
  final bool quiet;

  /// Drops the 24dp top gap for a header that opens the page.
  final bool first;

  /// Applies the screen margin itself. False inside an already-padded
  /// column (form-style screens like Settings).
  final bool inset;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final margin = inset ? PerchSpace.marginOf(context) : 0.0;
    final action = actionLabel;
    return Semantics(
      header: true,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          margin,
          first ? 0 : PerchSpace.xl,
          // The text button carries its own inner padding.
          action == null || !inset ? margin : margin - PerchSpace.sm,
          PerchSpace.sm,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: text.titleMedium?.copyWith(
                  color: quiet ? scheme.onSurfaceVariant : scheme.onSurface,
                ),
              ),
            ),
            if (action != null)
              TextButton(onPressed: onAction, child: Text(action)),
          ],
        ),
      ),
    );
  }
}
