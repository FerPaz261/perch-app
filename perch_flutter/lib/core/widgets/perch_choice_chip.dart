import 'package:material_ui/material_ui.dart';

/// Choice chip with a leading icon that swaps to a checkmark when selected,
/// avoiding Material's default check-over-icon scrim. Chips without an icon
/// use a plain [ChoiceChip].
class PerchChoiceChip extends StatelessWidget {
  const PerchChoiceChip({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final IconData icon;
  final Widget label;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      avatar: Icon(selected ? Icons.check : icon, size: 18),
      showCheckmark: false,
      label: label,
      selected: selected,
      onSelected: onSelected,
    );
  }
}
