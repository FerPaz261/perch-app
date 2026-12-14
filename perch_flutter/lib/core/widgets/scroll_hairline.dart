import 'package:material_ui/material_ui.dart';

import '../theme/perch_ink.dart';
import '../theme/tokens.dart';

/// App bar bottom edge: invisible at rest, a 1dp hairline once the page's
/// primary vertical scrollable scrolls beneath it. Replaces Material's
/// tint-on-scroll since `AppBar.shape` does not react to scrolled-under state.
///
/// Use as `AppBar(bottom: const ScrollHairline())`.
class ScrollHairline extends StatefulWidget implements PreferredSizeWidget {
  const ScrollHairline({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(PerchStroke.hairline);

  @override
  State<ScrollHairline> createState() => _ScrollHairlineState();
}

class _ScrollHairlineState extends State<ScrollHairline> {
  ScrollNotificationObserverState? _observer;
  bool _scrolled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _observer?.removeListener(_onScroll);
    _observer = ScrollNotificationObserver.maybeOf(context);
    _observer?.addListener(_onScroll);
  }

  @override
  void dispose() {
    _observer?.removeListener(_onScroll);
    _observer = null;
    super.dispose();
  }

  void _onScroll(ScrollNotification notification) {
    // Only the page's own vertical list, not nested or horizontal ones.
    if (notification.depth != 0 ||
        notification.metrics.axis != Axis.vertical ||
        notification is! ScrollUpdateNotification) {
      return;
    }
    final scrolled = notification.metrics.extentBefore > 0;
    if (scrolled != _scrolled) setState(() => _scrolled = scrolled);
  }

  @override
  Widget build(BuildContext context) {
    final ink = PerchInk.of(context);
    return AnimatedContainer(
      duration: PerchMotion.of(context, PerchMotion.short),
      height: PerchStroke.hairline,
      color: _scrolled ? ink.hairline : ink.hairline.withValues(alpha: 0),
    );
  }
}
