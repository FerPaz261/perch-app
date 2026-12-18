import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for reading and writing the signed-in user's settings and
/// exchange rates. Presentation depends only on this interface; the
/// concrete implementation lives in `data/` and is injected with a
/// Serverpod [Client].
abstract interface class SettingsRepository {
  /// The user's settings, or null when first-run onboarding hasn't
  /// completed yet.
  Future<UserSettings?> getSettings();

  /// First-run setup: creates settings, seeds starter categories, and
  /// creates a default USD rate. Idempotent.
  Future<UserSettings> bootstrap({
    required String displayName,
    required String baseCurrency,
    String languageCode = 'en',
  });

  Future<UserSettings> updateSettings({
    required String displayName,
    required String baseCurrency,
  });

  Future<List<ExchangeRate>> listExchangeRates();

  /// Creates or updates the rate for [quoteCurrency] (base units per 1
  /// unit of [quoteCurrency]).
  Future<ExchangeRate> setExchangeRate({
    required String quoteCurrency,
    required double rate,
  });
}
