import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Standard list row used across screens:
///
/// ```
/// [margin] (40dp avatar) [16] Title (bodyLarge)        Amount [margin]
///                             Meta (bodySmall)     Sub-amount
/// ```
///
/// Rows sit directly on `surface`, are at least 56dp tall (64dp with a meta
/// line), and the whole row is the tap target. Titles truncate; amounts do not.
class LedgerRow extends StatelessWidget {
  const LedgerRow({
    super.key,
    required this.title,
    this.leading,
    this.meta,
    this.trailing,
    this.subTrailing,
    this.onTap,
    this.selected = false,
    this.chevron = false,
    this.titleColor,
  });

  /// Usually a [LedgerAvatar].
  final Widget? leading;
  final String title;
  final String? meta;

  /// The amount (a `MoneyText`), or any trailing control.
  final Widget? trailing;

  /// Smaller line under the amount (converted value, received amount).
  final Widget? subTrailing;

  final VoidCallback? onTap;

  /// Highlights the row open in a list-detail pane with the M3 selected-item
  /// fill and selected semantics.
  final bool selected;

  /// Shows a trailing chevron for settings-style navigation rows.
  final bool chevron;

  /// Destructive settings rows (`error`).
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final margin = PerchSpace.marginOf(context);
    final meta = this.meta;
    final trailing = this.trailing;
    final subTrailing = this.subTrailing;

    final row = ConstrainedBox(
      constraints: BoxConstraints(minHeight: meta == null ? 56 : 64),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: margin,
          vertical: PerchSpace.sm,
        ),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: PerchSpace.lg),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyLarge?.copyWith(color: titleColor),
                  ),
                  if (meta != null)
                    Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: PerchSpace.lg),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  trailing,
                  if (subTrailing != null)
                    DefaultTextStyle.merge(
                      style: text.bodySmall,
                      child: subTrailing,
                    ),
                ],
              ),
            ],
            if (chevron) ...[
              const SizedBox(width: PerchSpace.sm),
              Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
            ],
          ],
        ),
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

/// 40dp circular row avatar with a 20dp icon. Pass the tonal fill:
/// `tertiaryContainer` for income, `surfaceContainerHighest` otherwise, or
/// the account's `AppColors.accountColor` family.
class LedgerAvatar extends StatelessWidget {
  const LedgerAvatar({
    super.key,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CircleAvatar(
        radius: PerchSpace.avatar / 2,
        backgroundColor: background,
        child: Icon(icon, size: 20, color: foreground),
      ),
    );
  }
}
