import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_store.dart';
import '../domain/settings_repository.dart';

/// [SettingsRepository] over the device's SQLite store. First-run
/// onboarding runs entirely against this in guest mode — same seeds, same
/// default rate, no network. Every write journals into the sync outbox.
class LocalSettingsRepositoryImpl implements SettingsRepository {
  const LocalSettingsRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<UserSettings?> getSettings() async {
    try {
      return await UserSettings.db.findFirstRow(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<UserSettings> bootstrap({
    required String displayName,
    required String baseCurrency,
    String languageCode = 'en',
  }) async {
    try {
      final existing = await UserSettings.db.findFirstRow(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
      );
      if (existing != null) return existing;

      final currency = _validCurrency(baseCurrency);
      final name = displayName.trim();
      if (name.isEmpty) {
        throw PerchException(
          message: 'Display name must not be empty.',
          code: logic.PerchErrorCode.displayNameRequired.name,
        );
      }

      return await _store.session.db.transaction((transaction) async {
        final settings = await UserSettings.db.insertRow(
          _store.session,
          UserSettings(displayName: name, baseCurrency: currency),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          UserSettings.t.tableName,
          settings.id!,
        );

        final existingCategories = await Category.db.count(
          _store.session,
          where: (t) => t.deletedAt.equals(null),
          transaction: transaction,
        );
        if (existingCategories == 0) {
          final seeds = logic.defaultCategorySeedsFor(languageCode);
          final seeded = await Category.db.insert(
            _store.session,
            [
              for (final (i, seed) in seeds.indexed)
                Category(
                  name: seed.name,
                  iconId: seed.iconId,
                  kind: CategoryKind.values.byName(seed.kind.name),
                  sortOrder: i,
                  archived: false,
                ),
            ],
            transaction: transaction,
          );
          for (final category in seeded) {
            await _store.journal(
              transaction,
              Category.t.tableName,
              category.id!,
            );
          }
        }

        // Seed an editable default rate for the non-base currency, so
        // converted totals work immediately; the user adjusts it in Settings.
        final quote = currency == 'USD' ? 'HNL' : 'USD';
        final rate = currency == 'USD'
            ? 1 / logic.defaultUsdToHnlRate
            : logic.defaultUsdToHnlRate;
        final seededRate = await ExchangeRate.db.insertRow(
          _store.session,
          ExchangeRate(quoteCurrency: quote, rate: rate),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          ExchangeRate.t.tableName,
          seededRate.id!,
        );

        return settings;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<UserSettings> updateSettings({
    required String displayName,
    required String baseCurrency,
  }) async {
    try {
      final settings = await UserSettings.db.findFirstRow(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
      );
      if (settings == null) {
        throw PerchException(
          message: 'Settings not found; run bootstrap first.',
          code: logic.PerchErrorCode.settingsNotFound.name,
        );
      }
      final name = displayName.trim();
      if (name.isEmpty) {
        throw PerchException(
          message: 'Display name must not be empty.',
          code: logic.PerchErrorCode.displayNameRequired.name,
        );
      }
      return await _store.session.db.transaction((transaction) async {
        final updated = await UserSettings.db.updateRow(
          _store.session,
          settings.copyWith(
            displayName: name,
            baseCurrency: _validCurrency(baseCurrency),
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          UserSettings.t.tableName,
          updated.id!,
        );
        return updated;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<List<ExchangeRate>> listExchangeRates() async {
    try {
      return await ExchangeRate.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
        orderBy: (t) => t.quoteCurrency,
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<ExchangeRate> setExchangeRate({
    required String quoteCurrency,
    required double rate,
  }) async {
    try {
      if (rate <= 0) {
        throw PerchException(
          message: 'The rate must be greater than zero.',
          code: logic.PerchErrorCode.rateMustBePositive.name,
        );
      }
      final quote = _validCurrency(quoteCurrency);
      final existing = await ExchangeRate.db.findFirstRow(
        _store.session,
        where: (t) => t.quoteCurrency.equals(quote) & t.deletedAt.equals(null),
      );
      return await _store.session.db.transaction((transaction) async {
        final saved = existing != null
            ? await ExchangeRate.db.updateRow(
                _store.session,
                existing.copyWith(
                  rate: rate,
                  updatedAt: DateTime.now().toUtc(),
                ),
                transaction: transaction,
              )
            : await ExchangeRate.db.insertRow(
                _store.session,
                ExchangeRate(quoteCurrency: quote, rate: rate),
                transaction: transaction,
              );
        await _store.journal(transaction, ExchangeRate.t.tableName, saved.id!);
        return saved;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  String _validCurrency(String code) {
    final normalized = logic.normalizeSupportedCurrency(code);
    if (normalized == null) {
      throw PerchException(
        message: logic.unsupportedCurrencyMessage(code),
        code: logic.PerchErrorCode.unsupportedCurrency.name,
        args: [code],
      );
    }
    return normalized;
  }
}
