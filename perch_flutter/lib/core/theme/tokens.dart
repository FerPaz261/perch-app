import 'package:material_ui/material_ui.dart';

/// Shared layout, spacing, radius, stroke, and motion tokens.
///
/// Feature code uses these instead of literal paddings, radii, stroke widths,
/// and durations so every screen stays visually consistent.

/// 4dp spacing scale.
abstract final class PerchSpace {
  /// Icon ↔ label, number ↔ currency hint.
  static const double xs = 4;

  /// Inside a row, between chips.
  static const double sm = 8;

  /// Row vertical padding, field ↔ helper.
  static const double md = 12;

  /// Compact screen margin; avatar ↔ text; inside the hero.
  static const double lg = 16;

  /// Between sections; medium screen margin; hero padding.
  static const double xl = 24;

  /// Expanded screen margin; between major page regions.
  static const double xxl = 32;

  /// Empty-state breathing room; top of onboarding.
  static const double xxxl = 48;

  /// Row avatar diameter.
  static const double avatar = 40;

  /// Second keyline for row text and inset dividers:
  /// compact margin + avatar + gap.
  static const double textKeyline = lg + avatar + lg;

  /// Bottom padding so the last row clears the FAB.
  static const double fabClearance = 96;

  /// Screen margin for the current window width.
  static double margin(double width) => width >= 1200
      ? xxl
      : width >= 600
      ? xl
      : lg;

  /// [margin] for the current window. Rows, headers and strips share it so
  /// everything aligns on one left keyline.
  static double marginOf(BuildContext context) =>
      margin(MediaQuery.sizeOf(context).width);
}

/// Corner radii. Pill shapes use [StadiumBorder] directly.
abstract final class PerchRadius {
  /// Square avatars, chart tooltips, badges.
  static const double sm = 8;

  /// Hero block, cards, inputs, dialogs.
  static const double md = 12;

  /// Bottom sheets (top corners only).
  static const double lg = 28;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgTop = BorderRadius.vertical(
    top: Radius.circular(lg),
  );
}

/// Stroke widths.
abstract final class PerchStroke {
  /// Dividers, card outlines, quiet input borders.
  static const double hairline = 1;

  /// Focused input border.
  static const double ink = 1.5;
}

/// Motion durations and curves. Always pair with a reduced-motion
/// fallback via [PerchMotion.of].
abstract final class PerchMotion {
  /// Button press feedback.
  static const Duration press = Duration(milliseconds: 90);

  /// Chip select, field focus, fades.
  static const Duration short = Duration(milliseconds: 200);

  /// Sheet open, bar fill, count-up.
  static const Duration medium = Duration(milliseconds: 300);

  /// Shared-axis page transitions.
  static const Duration page = Duration(milliseconds: 300);

  static const Curve pressCurve = Curves.easeOut;
  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Easing.emphasizedDecelerate;

  /// [duration], or zero when the platform requests reduced motion.
  static Duration of(BuildContext context, Duration duration) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}

/// Window classes and content max widths.
abstract final class PerchLayout {
  /// Medium window class starts here.
  static const double medium = 600;

  /// Expanded: NavigationRail and list-detail layout.
  static const double expanded = 840;

  /// Large: extended NavigationRail.
  static const double large = 1200;

  /// Max width for lists on medium widths.
  static const double listMaxWidth = 640;

  /// Max width for forms, sheets and dialogs to keep fields at a readable
  /// line length inside the 640 list cap.
  static const double formMaxWidth = 480;

  /// List pane width in list-detail at expanded / large.
  static const double listPaneExpanded = 480;
  static const double listPaneLarge = 520;

  /// Detail pane max width.
  static const double detailMaxWidth = 720;

  /// Whether the window is expanded or wider: rail, list-detail, dialogs
  /// instead of sheets.
  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= expanded;
}
