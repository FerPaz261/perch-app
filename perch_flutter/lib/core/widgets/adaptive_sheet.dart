import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Adaptive create/edit overlay: bottom sheet on compact and medium widths,
/// centered dialog from 840dp where a bottom sheet would stretch too wide.
Future<T?> showPerchSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  if (PerchLayout.isExpanded(context)) {
    return showDialog<T>(
      context: context,
      builder: (dialogContext) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PerchLayout.formMaxWidth,
            maxHeight: 720,
          ),
          // Sheets start under a drag handle; a dialog needs the room back.
          child: Padding(
            padding: const EdgeInsets.only(top: PerchSpace.xl),
            child: builder(dialogContext),
          ),
        ),
      ),
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: builder,
  );
}
