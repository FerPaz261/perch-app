import "package:material_ui/material_ui.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff8c4f26),
      surfaceTint: Color(0xff8c4f26),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffffdbc8),
      onPrimaryContainer: Color(0xff6f3811),
      secondary: Color(0xff765847),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffffdbc8),
      onSecondaryContainer: Color(0xff5c4131),
      tertiary: Color(0xff616033),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffe8e5ac),
      onTertiaryContainer: Color(0xff49491e),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfffff8f5),
      onSurface: Color(0xff221a15),
      onSurfaceVariant: Color(0xff52443c),
      outline: Color(0xff85746b),
      outlineVariant: Color(0xffd7c2b8),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff382e29),
      inversePrimary: Color(0xffffb68b),
      primaryFixed: Color(0xffffdbc8),
      onPrimaryFixed: Color(0xff321300),
      primaryFixedDim: Color(0xffffb68b),
      onPrimaryFixedVariant: Color(0xff6f3811),
      secondaryFixed: Color(0xffffdbc8),
      onSecondaryFixed: Color(0xff2b1609),
      secondaryFixedDim: Color(0xffe5bfa9),
      onSecondaryFixedVariant: Color(0xff5c4131),
      tertiaryFixed: Color(0xffe8e5ac),
      onTertiaryFixed: Color(0xff1d1d00),
      tertiaryFixedDim: Color(0xffcbc992),
      onTertiaryFixedVariant: Color(0xff49491e),
      surfaceDim: Color(0xffe7d7cf),
      surfaceBright: Color(0xfffff8f5),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffff1ea),
      surfaceContainer: Color(0xfffceae2),
      surfaceContainerHigh: Color(0xfff6e5dd),
      surfaceContainerHighest: Color(0xfff0dfd7),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff5a2802),
      surfaceTint: Color(0xff8c4f26),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff9d5d33),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff493121),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff856655),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff38380e),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff706f40),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffff8f5),
      onSurface: Color(0xff170f0b),
      onSurfaceVariant: Color(0xff41332c),
      outline: Color(0xff5e4f47),
      outlineVariant: Color(0xff7a6a61),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff382e29),
      inversePrimary: Color(0xffffb68b),
      primaryFixed: Color(0xff9d5d33),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff80461e),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff856655),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff6b4f3e),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff706f40),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff58572a),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffd3c3bc),
      surfaceBright: Color(0xfffff8f5),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffff1ea),
      surfaceContainer: Color(0xfff6e5dd),
      surfaceContainerHigh: Color(0xffeadad1),
      surfaceContainerHighest: Color(0xffdfcec6),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff4b2000),
      surfaceTint: Color(0xff8c4f26),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff723a13),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff3e2718),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff5e4333),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff2e2e05),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff4c4b20),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffff8f5),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff362a22),
      outlineVariant: Color(0xff55463e),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff382e29),
      inversePrimary: Color(0xffffb68b),
      primaryFixed: Color(0xff723a13),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff552500),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff5e4333),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff452d1e),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff4c4b20),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff35340b),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffc5b6ae),
      surfaceBright: Color(0xfffff8f5),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffffede5),
      surfaceContainer: Color(0xfff0dfd7),
      surfaceContainerHigh: Color(0xffe2d1c9),
      surfaceContainerHighest: Color(0xffd3c3bc),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffb68b),
      surfaceTint: Color(0xffffb68b),
      onPrimary: Color(0xff522300),
      primaryContainer: Color(0xff6f3811),
      onPrimaryContainer: Color(0xffffdbc8),
      secondary: Color(0xffe5bfa9),
      onSecondary: Color(0xff432b1c),
      secondaryContainer: Color(0xff5c4131),
      onSecondaryContainer: Color(0xffffdbc8),
      tertiary: Color(0xffcbc992),
      onTertiary: Color(0xff333209),
      tertiaryContainer: Color(0xff49491e),
      onTertiaryContainer: Color(0xffe8e5ac),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff1a120d),
      onSurface: Color(0xfff0dfd7),
      onSurfaceVariant: Color(0xffd7c2b8),
      outline: Color(0xff9f8d84),
      outlineVariant: Color(0xff52443c),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfff0dfd7),
      inversePrimary: Color(0xff8c4f26),
      primaryFixed: Color(0xffffdbc8),
      onPrimaryFixed: Color(0xff321300),
      primaryFixedDim: Color(0xffffb68b),
      onPrimaryFixedVariant: Color(0xff6f3811),
      secondaryFixed: Color(0xffffdbc8),
      onSecondaryFixed: Color(0xff2b1609),
      secondaryFixedDim: Color(0xffe5bfa9),
      onSecondaryFixedVariant: Color(0xff5c4131),
      tertiaryFixed: Color(0xffe8e5ac),
      onTertiaryFixed: Color(0xff1d1d00),
      tertiaryFixedDim: Color(0xffcbc992),
      onTertiaryFixedVariant: Color(0xff49491e),
      surfaceDim: Color(0xff1a120d),
      surfaceBright: Color(0xff413732),
      surfaceContainerLowest: Color(0xff140d08),
      surfaceContainerLow: Color(0xff221a15),
      surfaceContainer: Color(0xff261e19),
      surfaceContainerHigh: Color(0xff312823),
      surfaceContainerHighest: Color(0xff3d332d),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffd3bb),
      surfaceTint: Color(0xffffb68b),
      onPrimary: Color(0xff411a00),
      primaryContainer: Color(0xffc78053),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xfffcd4be),
      onSecondary: Color(0xff372012),
      secondaryContainer: Color(0xffac8a76),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xffe2dfa6),
      onTertiary: Color(0xff282701),
      tertiaryContainer: Color(0xff959361),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff1a120d),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffeed8cd),
      outline: Color(0xffc2aea4),
      outlineVariant: Color(0xff9f8d83),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfff0dfd7),
      inversePrimary: Color(0xff703912),
      primaryFixed: Color(0xffffdbc8),
      onPrimaryFixed: Color(0xff220a00),
      primaryFixedDim: Color(0xffffb68b),
      onPrimaryFixedVariant: Color(0xff5a2802),
      secondaryFixed: Color(0xffffdbc8),
      onSecondaryFixed: Color(0xff1f0c03),
      secondaryFixedDim: Color(0xffe5bfa9),
      onSecondaryFixedVariant: Color(0xff493121),
      tertiaryFixed: Color(0xffe8e5ac),
      onTertiaryFixed: Color(0xff121200),
      tertiaryFixedDim: Color(0xffcbc992),
      onTertiaryFixedVariant: Color(0xff38380e),
      surfaceDim: Color(0xff1a120d),
      surfaceBright: Color(0xff4d423d),
      surfaceContainerLowest: Color(0xff0c0603),
      surfaceContainerLow: Color(0xff241c17),
      surfaceContainer: Color(0xff2f2621),
      surfaceContainerHigh: Color(0xff3a312b),
      surfaceContainerHighest: Color(0xff463c36),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffece3),
      surfaceTint: Color(0xffffb68b),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xffffb181),
      onPrimaryContainer: Color(0xff190600),
      secondary: Color(0xffffece3),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffe1bba6),
      onSecondaryContainer: Color(0xff180701),
      tertiary: Color(0xfff6f3b8),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xffc8c58e),
      onTertiaryContainer: Color(0xff0c0c00),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff1a120d),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xffffece3),
      outlineVariant: Color(0xffd3bfb4),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfff0dfd7),
      inversePrimary: Color(0xff703912),
      primaryFixed: Color(0xffffdbc8),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffffb68b),
      onPrimaryFixedVariant: Color(0xff220a00),
      secondaryFixed: Color(0xffffdbc8),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffe5bfa9),
      onSecondaryFixedVariant: Color(0xff1f0c03),
      tertiaryFixed: Color(0xffe8e5ac),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xffcbc992),
      onTertiaryFixedVariant: Color(0xff121200),
      surfaceDim: Color(0xff1a120d),
      surfaceBright: Color(0xff594e48),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff261e19),
      surfaceContainer: Color(0xff382e29),
      surfaceContainerHigh: Color(0xff443934),
      surfaceContainerHighest: Color(0xff4f453f),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
  );

  /// Custom Color 1
  static const customColor1 = ExtendedColor(
    seed: Color(0xff283845),
    value: Color(0xff283845),
    light: ColorFamily(
      color: Color(0xff28638a),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffcae6ff),
      onColorContainer: Color(0xff004b70),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xff28638a),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffcae6ff),
      onColorContainer: Color(0xff004b70),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xff28638a),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffcae6ff),
      onColorContainer: Color(0xff004b70),
    ),
    dark: ColorFamily(
      color: Color(0xff96ccf8),
      onColor: Color(0xff00344f),
      colorContainer: Color(0xff004b70),
      onColorContainer: Color(0xffcae6ff),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xff96ccf8),
      onColor: Color(0xff00344f),
      colorContainer: Color(0xff004b70),
      onColorContainer: Color(0xffcae6ff),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xff96ccf8),
      onColor: Color(0xff00344f),
      colorContainer: Color(0xff004b70),
      onColorContainer: Color(0xffcae6ff),
    ),
  );

  List<ExtendedColor> get extendedColors => [
    customColor1,
  ];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
