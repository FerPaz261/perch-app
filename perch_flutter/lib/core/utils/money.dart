/// Money helpers. All amounts everywhere in Perch are `int` minor units
/// (centavos/cents) — never doubles — so sums stay exact. Division by 100
/// happens only here, at the display edge.
abstract final class Money {
  static const int minorPerUnit = 100;

  static const Map<String, String> _symbols = {'HNL': 'L', 'USD': r'$'};

  static String symbol(String currency) => _symbols[currency] ?? currency;

  /// Formats minor units for display: `L 1,250.50`, `-$ 45.00`.
  /// [showPlus] prefixes '+' on positive amounts (income rows).
  static String format(int minor, String currency, {bool showPlus = false}) {
    final sign = minor < 0 ? '-' : (showPlus ? '+' : '');
    return '$sign${symbol(currency)} ${digits(minor)}';
  }

  /// The unsigned, grouped figure alone — `1,250.50` — for screen-reader
  /// labels that speak the sign and currency as words.
  static String digits(int minor) {
    final abs = minor.abs();
    final units = _group(abs ~/ minorPerUnit);
    final cents = (abs % minorPerUnit).toString().padLeft(2, '0');
    return '$units.$cents';
  }

  /// The privacy-mode rendering of [format]: same sign and currency label
  /// (they carry the color-blind-safe semantics), digits hidden — `L ••••`.
  static String masked(int minor, String currency, {bool showPlus = false}) {
    final sign = minor < 0 ? '-' : (showPlus ? '+' : '');
    return '$sign${symbol(currency)} ••••';
  }

  /// Parses user input ("1,250.5", "-45") into minor units.
  /// Returns null when the input is not a valid amount.
  static int? parse(String input) {
    var text = input.trim().replaceAll(',', '').replaceAll(' ', '');
    if (text.isEmpty) return null;
    final negative = text.startsWith('-');
    if (negative) text = text.substring(1);
    final parts = text.split('.');
    if (parts.length > 2) return null;
    final units = int.tryParse(parts.first.isEmpty ? '0' : parts.first);
    if (units == null || units < 0) return null;
    var cents = 0;
    if (parts.length == 2) {
      final centsText = parts[1].isEmpty ? '0' : parts[1];
      if (centsText.length > 2) return null;
      final parsed = int.tryParse(centsText.padRight(2, '0'));
      if (parsed == null || parsed < 0) return null;
      cents = parsed;
    }
    final minor = units * minorPerUnit + cents;
    return negative ? -minor : minor;
  }

  /// Converts minor units using [rate] (target units per 1 source unit),
  /// rounding to the nearest minor unit immediately.
  static int convert(int minor, double rate) => (minor * rate).round();

  static String _group(int units) {
    final digits = units.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      final remaining = digits.length - 1 - i;
      if (remaining > 0 && remaining % 3 == 0) buffer.write(',');
    }
    return buffer.toString();
  }
}
