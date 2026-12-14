import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// The app's text theme: [displayFontString] (Ultra) on display and headline
/// roles; [bodyFontString] (ABeeZee) on title, body, and label roles, pinned
/// to `w400` because ABeeZee ships a single weight and synthetic bold smears.
///
/// Fonts are applied per [TextStyle] rather than through
/// `GoogleFonts.getTextTheme`, which still speaks the legacy
/// `package:flutter/material.dart` [TextTheme] type.
TextTheme createTextTheme(
  BuildContext context,
  String bodyFontString,
  String displayFontString,
) {
  final base = Theme.of(context).textTheme;
  TextStyle? body(TextStyle? style) => GoogleFonts.getFont(
    bodyFontString,
    textStyle: style?.copyWith(fontWeight: FontWeight.w400),
  );
  TextStyle? display(TextStyle? style) =>
      GoogleFonts.getFont(displayFontString, textStyle: style);
  return base.copyWith(
    displayLarge: display(base.displayLarge),
    displayMedium: display(base.displayMedium),
    displaySmall: display(base.displaySmall),
    headlineLarge: display(base.headlineLarge),
    headlineMedium: display(base.headlineMedium),
    headlineSmall: display(base.headlineSmall),
    titleLarge: body(base.titleLarge),
    titleMedium: body(base.titleMedium),
    titleSmall: body(base.titleSmall),
    bodyLarge: body(base.bodyLarge),
    bodyMedium: body(base.bodyMedium),
    bodySmall: body(base.bodySmall),
    labelLarge: body(base.labelLarge),
    labelMedium: body(base.labelMedium),
    labelSmall: body(base.labelSmall),
  );
}
