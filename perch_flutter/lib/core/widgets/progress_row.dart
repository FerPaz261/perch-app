import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Fill color for spending progress: `tertiary` while healthy, `primary`
/// from 85% used, `error` when over. The text label beside the bar conveys
/// the same state.
Color spendTone(
  ColorScheme scheme, {
  required double fraction,
  bool over = false,
}) => over
    ? scheme.error
    : fraction >= 0.85
    ? scheme.primary
    : scheme.tertiary;

/// 8dp pill progress bar on a `surfaceContainerHighest` track.
/// Animates on appear; reduced motion renders the final value immediately.
class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key, required this.fraction, required this.color});

  final double fraction;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: fraction.clamp(0.0, 1.0)),
        duration: PerchMotion.of(context, PerchMotion.medium),
        curve: PerchMotion.standard,
        builder: (_, value, _) => LinearProgressIndicator(
          value: value,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
          color: color,
          backgroundColor: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest,
        ),
      ),
    );
  }
}

/// Circular progress (K11, plans): 6dp stroke, rounded caps, an icon
/// inside. Fills when it appears; reduced motion shows the final value.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.fraction,
    required this.color,
    this.icon,
    this.size = PerchSpace.avatar,
    this.strokeWidth = 6,
  });

  final double fraction;
  final Color color;
  final IconData? icon;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    return ExcludeSemantics(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: fraction.clamp(0.0, 1.0)),
                duration: PerchMotion.of(context, PerchMotion.medium),
                curve: PerchMotion.standard,
                builder: (_, value, _) => CircularProgressIndicator(
                  value: value,
                  strokeWidth: strokeWidth,
                  strokeCap: StrokeCap.round,
                  color: color,
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest,
                ),
              ),
            ),
            if (icon != null) Icon(icon, size: size * 0.4, color: color),
          ],
        ),
      ),
    );
  }
}

/// Progress list row showing state first, then the figures.
///
/// ```
/// (avatar) Groceries                       L 1,800 left
///          ██████████░░░░░░░   L 4,200 of L 6,000
/// ```
///
/// When over budget, [status] uses `error` with a warning icon. Plans pass a
/// [ProgressRing] as [leading] and leave [fraction] null so the second line
/// shows only [caption].
class ProgressRow extends StatelessWidget {
  const ProgressRow({
    super.key,
    required this.title,
    required this.status,
    this.leading,
    this.fraction,
    this.over = false,
    this.color,
    this.caption,
    this.onTap,
    this.selected = false,
  });

  final Widget? leading;
  final String title;

  /// The headline: remaining, not a percentage ("L 1,800 left").
  final String status;

  /// Bar fill, 0–1. Null hides the bar.
  final double? fraction;
  final bool over;

  /// Bar color; defaults to [spendTone].
  final Color? color;

  /// The numbers ("L 4,200 of L 6,000") or a plan's pace line.
  final String? caption;

  final VoidCallback? onTap;

  /// Highlights the row open in a list-detail pane with the M3 selected-item
  /// fill and selected semantics.
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final margin = PerchSpace.marginOf(context);
    final fraction = this.fraction;
    final caption = this.caption;
    final statusColor = over ? scheme.error : scheme.onSurface;
    final captionText = caption == null
        ? null
        : Text(
            caption,
            maxLines: 2,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          );

    final row = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: margin,
        vertical: PerchSpace.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: PerchSpace.lg),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyLarge,
                      ),
                    ),
                    const SizedBox(width: PerchSpace.sm),
                    if (over) ...[
                      Icon(
                        Icons.warning_amber_rounded,
                        size: 18,
                        color: scheme.error,
                      ),
                      const SizedBox(width: PerchSpace.xs),
                    ],
                    Text(
                      status,
                      style: text.bodyLarge?.copyWith(
                        color: statusColor,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: PerchSpace.sm),
                if (fraction != null) ...[
                  ProgressBar(
                    fraction: fraction,
                    color:
                        color ??
                        spendTone(scheme, fraction: fraction, over: over),
                  ),
                  if (captionText != null) ...[
                    const SizedBox(height: PerchSpace.xs),
                    captionText,
                  ],
                ] else
                  ?captionText,
              ],
            ),
          ),
        ],
      ),
    );

    final tappable = onTap == null ? row : InkWell(onTap: onTap, child: row);
    return MergeSemantics(
      child: Semantics(
        selected: selected,
        child: selected
            ? ColoredBox(color: scheme.secondaryContainer, child: tappable)
            : tappable,
      ),
    );
  }
}
