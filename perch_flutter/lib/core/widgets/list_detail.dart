import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Two-pane list-detail layout for expanded widths: the list stays on the
/// left (480dp, or 520dp from 1200dp), separated by a hairline from the
/// detail pane capped at 720dp. Below 840dp screens push the detail route
/// instead; check [PerchLayout.isExpanded] at tap time.
class ListDetailLayout extends StatelessWidget {
  const ListDetailLayout({
    super.key,
    required this.list,
    required this.detail,
    required this.placeholder,
  });

  final Widget list;

  /// The selected item's screen, or null for [placeholder].
  final Widget? detail;

  /// Shown in the right pane when nothing is selected.
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: width >= PerchLayout.large
              ? PerchLayout.listPaneLarge
              : PerchLayout.listPaneExpanded,
          child: list,
        ),
        const VerticalDivider(width: PerchStroke.hairline),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: PerchLayout.detailMaxWidth,
              ),
              child: AnimatedSwitcher(
                duration: PerchMotion.of(context, PerchMotion.short),
                child: detail ?? placeholder,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
