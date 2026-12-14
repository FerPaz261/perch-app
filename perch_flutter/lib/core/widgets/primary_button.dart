import 'package:material_ui/material_ui.dart';

/// Primary filled M3 action button in `primary`, kept flat with no elevation.
/// Busy states pass `onPressed: null` while keeping their label.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.icon,
    this.expand = false,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;

  /// Fill the available width (sheet and form Save buttons).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final style = FilledButton.styleFrom(
      minimumSize: Size(expand ? double.infinity : 64, 48),
      elevation: 0,
    );
    final icon = this.icon;
    return icon == null
        ? FilledButton(onPressed: onPressed, style: style, child: child)
        : FilledButton.icon(
            onPressed: onPressed,
            style: style,
            icon: icon,
            label: child,
          );
  }
}
