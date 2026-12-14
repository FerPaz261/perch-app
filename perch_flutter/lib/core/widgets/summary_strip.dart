import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// One labeled figure in a [SummaryStrip].
class SummaryItem {
  const SummaryItem(this.label, this.value);

  final String label;

  /// Usually a `MoneyText`.
  final Widget value;
}

/// Equal-width label/value summary columns (e.g. Income, Expenses, Net)
/// without a surrounding box.
class SummaryStrip extends StatelessWidget {
  const SummaryStrip({super.key, required this.items});

  final List<SummaryItem> items;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final margin = PerchSpace.marginOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        margin,
        PerchSpace.md,
        margin,
        PerchSpace.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in items)
            Expanded(
              child: MergeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.label,
                      style: text.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: PerchSpace.xs),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: item.value,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
