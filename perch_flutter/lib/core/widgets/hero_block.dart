import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Screen hero card: a flat `primaryContainer` block with `md` radius, no
/// border, and no shadow. Holds a label, the primary figure, and one
/// supporting line.
///
/// Text inside defaults to `onPrimaryContainer`; pass
/// `MoneyText(color: scheme.onPrimaryContainer)` for the [value].
class HeroBlock extends StatelessWidget {
  const HeroBlock({
    super.key,
    required this.label,
    required this.value,
    this.supporting,
    this.onTap,
  });

  /// What the number is ("Everything you have · L"), `labelLarge`.
  final String label;

  /// The primary figure, typically in an Ultra display style.
  final Widget value;

  /// One supporting line under the number (`bodyMedium`).
  final Widget? supporting;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final on = scheme.onPrimaryContainer;

    return Material(
      color: scheme.primaryContainer,
      shape: const RoundedRectangleBorder(borderRadius: PerchRadius.mdAll),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(PerchSpace.xl),
          child: DefaultTextStyle.merge(
            style: TextStyle(color: on),
            child: IconTheme.merge(
              data: IconThemeData(color: on),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label, style: text.labelLarge?.copyWith(color: on)),
                  const SizedBox(height: PerchSpace.xs),
                  value,
                  if (supporting != null) ...[
                    const SizedBox(height: PerchSpace.xs),
                    DefaultTextStyle.merge(
                      style: text.bodyMedium?.copyWith(color: on),
                      child: supporting!,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
