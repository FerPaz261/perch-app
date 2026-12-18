import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

/// Localization delegates matching `package:material_ui`'s [MaterialApp]:
/// combines Perch's generated [AppLocalizations.delegate] with `material_ui`'s
/// Material, Cupertino, and Widgets delegates.
const List<LocalizationsDelegate<dynamic>> perchLocalizationsDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

/// Shorthand for reading the active [AppLocalizations] from a widget's context.
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Composed helpers built on top of generated ARB getters.
extension AppLocalizationsHelpers on AppLocalizations {
  String importSummary(int imported, int skipped) => skipped == 0
      ? importSummaryAdded(imported)
      : importSummaryWithSkipped(imported, skipped);

  String spokenCurrency(String currency) => switch (currency) {
    'HNL' => spokenCurrencyHnl,
    'USD' => spokenCurrencyUsd,
    _ => currency,
  };

  String spokenAmount(String? sign, String figure, String currency) =>
      [?sign, figure, spokenCurrency(currency)].join(' ');

  String categoryUsageMeta(int entries, int rules) => [
    if (entries > 0) categoryUsageEntries(entries),
    if (rules > 0) categoryUsageRules(rules),
  ].join(' · ');

  String mergeConfirmMessage(
    String from,
    String into,
    int entries,
    int rules,
    bool hasBudget,
  ) {
    final budget = hasBudget ? mergeBudgetMoves(from, into) : '';
    final total = entries + rules;
    if (total == 0) {
      return mergeConfirmEverything(from, into, budget);
    }
    final what = switch ((entries > 0, rules > 0)) {
      (true, true) => categoryUsageAnd(
        categoryUsageEntries(entries),
        categoryUsageRules(rules),
      ),
      (true, false) => categoryUsageEntries(entries),
      (false, true) => categoryUsageRules(rules),
      (false, false) => '',
    };
    return total == 1
        ? mergeConfirmSingle(what, from, into, budget)
        : mergeConfirmMultiple(what, from, into, budget);
  }
}
