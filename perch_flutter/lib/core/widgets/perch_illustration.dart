import 'package:material_ui/material_ui.dart';

import '../theme/perch_ink.dart';

/// Spot illustrations used across empty, onboarding, and status screens.
enum PerchArt {
  /// Empty month in Activity: "A fresh month". Bird on a bare branch.
  freshMonth(Icons.eco_outlined),

  /// No accounts yet: an empty nest waiting on a branch.
  emptyNest(Icons.account_balance_outlined),

  /// No budgets yet: a sprig in a small pot.
  sprig(Icons.pie_chart_outline),

  /// No plans yet: bird looking toward a far branch.
  farBranch(Icons.flag_outlined),

  /// No recurring rules: a branch with a ring of leaves.
  leafRing(Icons.autorenew),

  /// Stats with nothing to chart yet: bird peeking over an empty ledge.
  peek(Icons.insights_outlined),

  /// Welcome and onboarding: the bird landing on its perch.
  landing(Icons.waving_hand_outlined),

  /// Web notice: the bird in its nest, at home on a phone.
  nestAtHome(Icons.smartphone_outlined),

  /// Celebration (month closed under budget, plan reached): bird with a
  /// sprig in its beak.
  celebrate(Icons.celebration_outlined);

  const PerchArt(this.icon);

  /// Outlined glyph rendered inside the circular ink stroke.
  final IconData icon;
}

/// Decorative circular line-art slot (~120dp), hidden from screen readers
/// since the accompanying title conveys the message.
class PerchIllustration extends StatelessWidget {
  const PerchIllustration(this.art, {super.key, this.size = 120});

  final PerchArt art;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ink = PerchInk.of(context);
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            shape: CircleBorder(side: BorderSide(color: ink.ink, width: 2)),
          ),
          child: Icon(art.icon, size: size * 0.4, color: ink.ink),
        ),
      ),
    );
  }
}
