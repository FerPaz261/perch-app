import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// Semantic color lookups on top of the app theme: income uses tertiary
/// (olive), expense uses plain onSurface, transfers use the slate-blue custom
/// color, and error is reserved for errors.
abstract final class AppColors {
  /// Slate-blue family for transfers and informational data, resolved for
  /// the current brightness.
  static ColorFamily transfer(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? MaterialTheme.customColor1.dark
      : MaterialTheme.customColor1.light;

  /// Account tile palette, indexed by `Account.colorIndex` (wraps around):
  /// terracotta, olive, slate, tan, then their containers.
  static List<ColorFamily> accountPalette(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final slate = transfer(context);
    return [
      ColorFamily(
        color: scheme.primary,
        onColor: scheme.onPrimary,
        colorContainer: scheme.primaryContainer,
        onColorContainer: scheme.onPrimaryContainer,
      ),
      ColorFamily(
        color: scheme.tertiary,
        onColor: scheme.onTertiary,
        colorContainer: scheme.tertiaryContainer,
        onColorContainer: scheme.onTertiaryContainer,
      ),
      slate,
      ColorFamily(
        color: scheme.secondary,
        onColor: scheme.onSecondary,
        colorContainer: scheme.secondaryContainer,
        onColorContainer: scheme.onSecondaryContainer,
      ),
      ColorFamily(
        color: scheme.primaryContainer,
        onColor: scheme.onPrimaryContainer,
        colorContainer: scheme.primary,
        onColorContainer: scheme.onPrimary,
      ),
      ColorFamily(
        color: scheme.tertiaryContainer,
        onColor: scheme.onTertiaryContainer,
        colorContainer: scheme.tertiary,
        onColorContainer: scheme.onTertiary,
      ),
    ];
  }

  static ColorFamily accountColor(BuildContext context, int colorIndex) {
    final palette = accountPalette(context);
    return palette[colorIndex % palette.length];
  }
}
