const supportedCurrencies = {'HNL', 'USD'};

/// Normalized ISO 4217 code, or null when the code is unsupported. Callers
/// throw their side's PerchException with [unsupportedCurrencyMessage].
String? normalizeSupportedCurrency(String code) {
  final normalized = code.trim().toUpperCase();
  return supportedCurrencies.contains(normalized) ? normalized : null;
}

String unsupportedCurrencyMessage(String code) =>
    'Unsupported currency "$code"; expected one of $supportedCurrencies.';

String missingRateMessage(String currency) =>
    'No exchange rate set for $currency. Add one in Settings first.';

/// Thrown by [CurrencyConverterCore.toBase] when no rate is known for the
/// requested currency; each side translates it into its own PerchException
/// using [missingRateMessage].
class MissingRateException implements Exception {
  const MissingRateException(this.currency);

  final String currency;

  @override
  String toString() => missingRateMessage(currency);
}

/// Converts amounts into the user's base currency. Rates are approximate,
/// so converted amounts round to int immediately and sums stay int.
class CurrencyConverterCore {
  const CurrencyConverterCore({
    required this.baseCurrency,
    required Map<String, double> ratesByQuote,
  }) : _ratesByQuote = ratesByQuote;

  final String baseCurrency;
  final Map<String, double> _ratesByQuote;

  int toBase(int amountMinor, String currency) {
    if (currency == baseCurrency) return amountMinor;
    final rate = _ratesByQuote[currency];
    if (rate == null) throw MissingRateException(currency);
    return (amountMinor * rate).round();
  }

  /// Converts [amountMinor] of [from] into [to], routing through the base
  /// currency. An estimate only — real conversions round twice (into base,
  /// then out again) so callers that let the user correct the result (e.g.
  /// a recurring rule's foreign-price reminder) should treat this as a
  /// starting point, not the final figure.
  int convert(int amountMinor, {required String from, required String to}) {
    if (from == to) return amountMinor;
    final inBase = toBase(amountMinor, from);
    if (to == baseCurrency) return inBase;
    final rate = _ratesByQuote[to];
    if (rate == null) throw MissingRateException(to);
    return (inBase / rate).round();
  }
}
