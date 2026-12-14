import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

/// Stroke tokens for hairlines and focused inputs.
///
/// Read with `PerchInk.of(context)`.
@immutable
class PerchInk extends ThemeExtension<PerchInk> {
  const PerchInk({
    required this.ink,
    required this.hairline,
    this.inkWidth = PerchStroke.ink,
    this.hairlineWidth = PerchStroke.hairline,
  });

  /// Builds the extension for [scheme] (light, dark or any contrast level).
  factory PerchInk.from(ColorScheme scheme) => PerchInk(
    ink: scheme.onSurface,
    hairline: scheme.outlineVariant,
  );

  /// Stroke color for focused inputs.
  final Color ink;

  /// Divider and quiet-outline color.
  final Color hairline;

  final double inkWidth;
  final double hairlineWidth;

  BorderSide get inkSide => BorderSide(color: ink, width: inkWidth);
  BorderSide get hairlineSide =>
      BorderSide(color: hairline, width: hairlineWidth);

  static PerchInk of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<PerchInk>() ?? PerchInk.from(theme.colorScheme);
  }

  @override
  PerchInk copyWith({
    Color? ink,
    Color? hairline,
    double? inkWidth,
    double? hairlineWidth,
  }) => PerchInk(
    ink: ink ?? this.ink,
    hairline: hairline ?? this.hairline,
    inkWidth: inkWidth ?? this.inkWidth,
    hairlineWidth: hairlineWidth ?? this.hairlineWidth,
  );

  @override
  PerchInk lerp(covariant PerchInk? other, double t) {
    if (other == null) return this;
    return PerchInk(
      ink: Color.lerp(ink, other.ink, t)!,
      hairline: Color.lerp(hairline, other.hairline, t)!,
      inkWidth: lerpDouble(inkWidth, other.inkWidth, t)!,
      hairlineWidth: lerpDouble(hairlineWidth, other.hairlineWidth, t)!,
    );
  }
}
