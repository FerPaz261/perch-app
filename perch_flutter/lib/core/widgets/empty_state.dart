import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';
import 'perch_illustration.dart';

/// Empty, first-run, and error states: illustration or icon, title, message,
/// and optional action. Pass [art] for empty/first-run moments and [icon] for
/// error or filtered-empty states.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.art,
    this.icon,
    this.action,
  }) : assert(art == null || icon == null, 'Pass art or icon, not both');

  final PerchArt? art;
  final IconData? icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final art = this.art;
    final icon = this.icon;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: PerchSpace.xl,
            vertical: PerchSpace.xxxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (art != null) ...[
                PerchIllustration(art),
                const SizedBox(height: PerchSpace.xl),
              ] else if (icon != null) ...[
                Icon(icon, size: 32, color: colors.onSurfaceVariant),
                const SizedBox(height: PerchSpace.lg),
              ],
              Text(
                title,
                // Display heading for empty states; standard title for errors.
                style: art != null ? text.headlineMedium : text.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: PerchSpace.sm),
              Text(
                message,
                style: text.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              if (action != null) ...[
                const SizedBox(height: PerchSpace.xl),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
