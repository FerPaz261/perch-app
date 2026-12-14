import 'package:material_ui/material_ui.dart';

import 'perch_ink.dart';
import 'theme.dart';
import 'tokens.dart';

/// Component theme layer on top of [MaterialTheme]. Every color scheme
/// variant from `theme.dart` is decorated here with flat, hairline-bordered
/// component themes and the [PerchInk] extension.
class PerchTheme {
  const PerchTheme(this.material);

  final MaterialTheme material;

  ThemeData light() => _decorate(material.light());
  ThemeData dark() => _decorate(material.dark());
  ThemeData lightHighContrast() => _decorate(material.lightHighContrast());
  ThemeData darkHighContrast() => _decorate(material.darkHighContrast());

  static ThemeData _decorate(ThemeData base) {
    final scheme = base.colorScheme;
    final ink = PerchInk.from(scheme);
    final restSide = BorderSide(
      color: scheme.outline,
      width: PerchStroke.hairline,
    );

    OutlineInputBorder inputBorder(BorderSide side) => OutlineInputBorder(
      borderRadius: PerchRadius.mdAll,
      borderSide: side,
    );

    return base.copyWith(
      extensions: [ink],

      // Plain surface, never tinted, no elevation shadow on scroll.
      // The scrolled-under hairline is added by the shared app bar widget.
      appBarTheme: AppBarThemeData(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),

      // Outlined inputs: 1dp outline at rest, 1.5dp ink on focus, 1.5dp error.
      inputDecorationTheme: InputDecorationThemeData(
        filled: false,
        border: inputBorder(restSide),
        enabledBorder: inputBorder(restSide),
        disabledBorder: inputBorder(
          BorderSide(color: scheme.outlineVariant, width: PerchStroke.hairline),
        ),
        focusedBorder: inputBorder(ink.inkSide),
        errorBorder: inputBorder(
          BorderSide(color: scheme.error, width: PerchStroke.ink),
        ),
        focusedErrorBorder: inputBorder(
          BorderSide(color: scheme.error, width: PerchStroke.ink),
        ),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith((states) {
          final color = states.contains(WidgetState.error)
              ? scheme.error
              : states.contains(WidgetState.focused)
              ? scheme.onSurface
              : scheme.onSurfaceVariant;
          return TextStyle(color: color);
        }),
      ),

      // Outlined at rest, secondaryContainer with a checkmark when selected.
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        showCheckmark: true,
        checkmarkColor: scheme.onSecondaryContainer,
        color: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.secondaryContainer
              : scheme.surface,
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? BorderSide.none
              : restSide,
        ),
        elevation: 0,
        pressElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      // Flat primary FAB with no elevation shadow.
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        disabledElevation: 0,
      ),

      // Secondary buttons keep a 1dp outline across states.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          side: WidgetStateBorderSide.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? BorderSide(
                    color: scheme.onSurface.withValues(alpha: 0.12),
                    width: PerchStroke.hairline,
                  )
                : restSide,
          ),
        ),
      ),

      // Hairline dividers.
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: PerchStroke.hairline,
      ),

      // Flat cards: surface fill, hairline outline, no shadow.
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: PerchRadius.mdAll,
          side: ink.hairlineSide,
        ),
      ),

      // Modal sheets and dialogs.
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        modalBackgroundColor: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(borderRadius: PerchRadius.lgTop),
      ),
      dialogTheme: const DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: PerchRadius.mdAll),
      ),

      // Navigation bar and rail: indicator pill carries the active tint.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surface,
        elevation: 0,
      ),

      // Progress tracks use surfaceContainerHighest.
      progressIndicatorTheme: ProgressIndicatorThemeData(
        linearTrackColor: scheme.surfaceContainerHighest,
        circularTrackColor: scheme.surfaceContainerHighest,
      ),
    );
  }
}
