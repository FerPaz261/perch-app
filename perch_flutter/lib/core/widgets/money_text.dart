import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../privacy/privacy_cubit.dart';
import '../strings/app_strings.dart';
import '../theme/app_colors.dart';
import '../utils/money.dart';

/// A money amount rendered with Perch's color-blind-safe semantics:
/// income gets `+` and olive tertiary, expense gets `−` in plain onSurface,
/// transfers use the slate-blue custom color. Hue is never the only signal —
/// the sign always travels with the color. Figures are tabular so columns of
/// amounts align.
class MoneyText extends StatelessWidget {
  const MoneyText(
    this.minor,
    this.currency, {
    super.key,
    this.type,
    this.style,
    this.muted = false,
    this.signed = false,
    this.color,
  });

  /// Amount in minor units; sign semantics come from [type].
  final int minor;
  final String currency;

  /// Colors/signs the amount by transaction type. Null renders a neutral
  /// balance (its own `-` when negative, no `+`).
  final TransactionType? type;
  final TextStyle? style;

  /// Renders in onSurfaceVariant (secondary emphasis) when no type applies.
  final bool muted;

  /// For typeless net amounts (day subtotals): always show the sign, and
  /// tint gains olive like income. Ignored when [type] is set.
  final bool signed;

  /// Overrides the neutral color (no [type], not [signed]) — e.g.
  /// `onPrimaryContainer` inside a hero block. Typed amounts keep their
  /// semantic colors.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Privacy toggle: signs and colors keep carrying the semantics, only
    // the digits hide. Watching the cubit rebuilds every amount on flip.
    final hidden = context.watch<PrivacyCubit>().state;
    String fmt(int minor, {bool showPlus = false}) => hidden
        ? Money.masked(minor, currency, showPlus: showPlus)
        : Money.format(minor, currency, showPlus: showPlus);

    // Read the sign and currency as words ("minus 520.00 lempiras");
    // privacy mode never leaks digits to screen readers either.
    String spoken({required bool negative, bool plus = false}) =>
        AppStrings.spokenAmount(
          negative
              ? AppStrings.spokenMinus
              : (plus ? AppStrings.spokenPlus : null),
          hidden ? AppStrings.spokenHidden : Money.digits(minor),
          currency,
        );

    if (type == null && signed) {
      final base = style ?? Theme.of(context).textTheme.bodyLarge;
      return Semantics(
        label: spoken(negative: minor < 0, plus: true),
        excludeSemantics: true,
        child: Text(
          minor >= 0 ? fmt(minor, showPlus: true) : '−${fmt(-minor)}',
          style: base?.copyWith(
            color: minor >= 0
                ? scheme.tertiary
                : (muted ? scheme.onSurfaceVariant : scheme.onSurface),
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      );
    }
    final (text, color) = switch (type) {
      TransactionType.income => (fmt(minor, showPlus: true), scheme.tertiary),
      TransactionType.expense => ('−${fmt(minor)}', scheme.onSurface),
      TransactionType.transfer => (
        fmt(minor),
        AppColors.transfer(context).color,
      ),
      null => (
        minor < 0 ? '−${fmt(-minor)}' : fmt(minor),
        this.color ?? (muted ? scheme.onSurfaceVariant : scheme.onSurface),
      ),
    };
    final label = switch (type) {
      TransactionType.income => spoken(negative: false, plus: true),
      TransactionType.expense => spoken(negative: true),
      TransactionType.transfer => spoken(negative: false),
      null => spoken(negative: minor < 0),
    };
    final base = style ?? Theme.of(context).textTheme.bodyLarge;
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Text(
        text,
        style: base?.copyWith(
          color: color,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
