import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../strings/app_strings.dart';
import '../theme/tokens.dart';

/// App-wide skeleton loading configuration (`skeletonizer`). Colors follow
/// the active theme brightness, and reduced motion switches the pulse to a
/// static fill.
///
/// Place once above every route: `MaterialApp(builder: (c, child) =>
/// PerchSkeletonScope(child: child!))`.
class PerchSkeletonScope extends StatelessWidget {
  const PerchSkeletonScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final PaintingEffect effect = MediaQuery.disableAnimationsOf(context)
        ? SolidColorEffect(color: scheme.surfaceContainerHigh)
        : PulseEffect(
            from: scheme.surfaceContainerHigh,
            to: scheme.surfaceContainerHighest,
          );
    return SkeletonizerConfig(
      data: SkeletonizerConfigData(
        effectResolver: (_) => effect,
        brightness: theme.brightness,
        containersColor: scheme.surfaceContainerHigh,
      ),
      child: child,
    );
  }
}

/// Skeleton rows matching [LedgerRow] geometry: 40dp avatar, title and meta
/// lines, and a trailing amount.
class SkeletonRows extends StatelessWidget {
  const SkeletonRows({super.key, this.count = 6, this.progress = false});

  final int count;

  /// Renders a progress bar bone under the title instead of a meta line.
  final bool progress;

  @override
  Widget build(BuildContext context) {
    final margin = PerchSpace.marginOf(context);
    return _Zone(
      child: Column(
        children: [
          for (var i = 0; i < count; i++)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: margin,
                vertical: PerchSpace.md,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Bone.circle(size: PerchSpace.avatar),
                  const SizedBox(width: PerchSpace.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Vary widths so it reads as a list, not a grid.
                        Bone.text(words: 2 + i % 2, fontSize: 16),
                        const SizedBox(height: PerchSpace.xs),
                        if (progress)
                          const Bone(
                            height: 8,
                            width: double.infinity,
                            uniRadius: 4,
                          )
                        else
                          const Bone.text(words: 2, fontSize: 12),
                      ],
                    ),
                  ),
                  const SizedBox(width: PerchSpace.lg),
                  const Bone.text(words: 1, fontSize: 16),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A whole loading page, built from the parts a screen actually has.
class PageSkeleton extends StatelessWidget {
  const PageSkeleton({
    super.key,
    this.hero = false,
    this.summary = false,
    this.chart = false,
    this.progress = false,
    this.rows = 6,
  });

  /// Hero block (Home, Budgets, Plans).
  final bool hero;

  /// Summary strip (Activity).
  final bool summary;

  /// Chart placeholder (Stats).
  final bool chart;

  /// Progress rows instead of plain ledger rows.
  final bool progress;

  final int rows;

  @override
  Widget build(BuildContext context) {
    final margin = PerchSpace.marginOf(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: PerchLayout.listMaxWidth),
        child: _Zone(
          child: ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.only(top: PerchSpace.lg),
            children: [
              if (hero)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    margin,
                    0,
                    margin,
                    PerchSpace.lg,
                  ),
                  child: const Bone(
                    height: 132,
                    width: double.infinity,
                    borderRadius: PerchRadius.mdAll,
                  ),
                ),
              if (summary)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    margin,
                    0,
                    margin,
                    PerchSpace.lg,
                  ),
                  child: Row(
                    children: [
                      for (var i = 0; i < 3; i++)
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Bone.text(words: 1, fontSize: 12),
                              SizedBox(height: PerchSpace.xs),
                              Bone.text(words: 1, fontSize: 16),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              if (chart)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    margin,
                    0,
                    margin,
                    PerchSpace.xl,
                  ),
                  child: const Bone(
                    height: 180,
                    width: double.infinity,
                    borderRadius: PerchRadius.mdAll,
                  ),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  margin,
                  PerchSpace.sm,
                  margin,
                  PerchSpace.sm,
                ),
                child: const Bone.text(words: 2, fontSize: 16),
              ),
              SkeletonRows(count: rows, progress: progress),
            ],
          ),
        ),
      ),
    );
  }
}

/// Loading shape for sheets and forms: a big amount line and a few fields.
class FormSkeleton extends StatelessWidget {
  const FormSkeleton({super.key, this.fields = 4});

  final int fields;

  @override
  Widget build(BuildContext context) {
    return _Zone(
      child: Padding(
        padding: const EdgeInsets.all(PerchSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: Bone.text(words: 2, fontSize: 45)),
            const SizedBox(height: PerchSpace.xl),
            for (var i = 0; i < fields; i++) ...[
              const Bone(
                height: 56,
                width: double.infinity,
                borderRadius: PerchRadius.mdAll,
              ),
              const SizedBox(height: PerchSpace.lg),
            ],
            const Bone(height: 48, width: double.infinity, uniRadius: 24),
          ],
        ),
      ),
    );
  }
}

/// A full-screen loading state for app gates (launch, catch-up, adoption):
/// the shape of Home, so the first real frame lands in place.
class LoadingScaffold extends StatelessWidget {
  const LoadingScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: PageSkeleton(hero: true)));
  }
}

/// Shades only the [Bone]s inside; announced once as "Loading" to screen
/// readers instead of a pile of empty shapes.
class _Zone extends StatelessWidget {
  const _Zone({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppStrings.loading,
      liveRegion: true,
      child: ExcludeSemantics(child: Skeletonizer.zone(child: child)),
    );
  }
}
