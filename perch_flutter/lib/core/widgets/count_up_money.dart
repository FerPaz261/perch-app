import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';
import 'money_text.dart';

/// A hero amount that counts up on first load only; later rebuilds and
/// refreshed values swap in without replaying the count. Reduced motion
/// renders the final value immediately.
class CountUpMoney extends StatefulWidget {
  const CountUpMoney({
    super.key,
    required this.minor,
    required this.currency,
    this.style,
    this.color,
  });

  final int minor;
  final String currency;
  final TextStyle? style;

  /// Neutral color override, see [MoneyText.color].
  final Color? color;

  @override
  State<CountUpMoney> createState() => _CountUpMoneyState();
}

class _CountUpMoneyState extends State<CountUpMoney> {
  bool _counted = false;

  @override
  Widget build(BuildContext context) {
    Widget money(int minor) => MoneyText(
      minor,
      widget.currency,
      style: widget.style,
      color: widget.color,
    );
    // Reduced motion: no count at all (a zero-length animation would end
    // synchronously inside build).
    if (_counted || MediaQuery.disableAnimationsOf(context)) {
      return money(widget.minor);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: widget.minor.toDouble()),
      duration: PerchMotion.medium,
      curve: PerchMotion.standard,
      onEnd: () => setState(() => _counted = true),
      builder: (_, value, _) => money(value.round()),
    );
  }
}
