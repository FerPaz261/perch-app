import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/session/session_mode_cubit.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/locale_button.dart';
import '../../../core/widgets/perch_illustration.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/theme_mode_button.dart';

/// First-run choice. "Start on this device" is the primary path — a fast
/// local app with no account; signing in is the secondary path for people
/// who already have a nest on the server.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      bottomNavigationBar: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.all(PerchSpace.sm),
          child: Center(
            heightFactor: 1,
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: PerchSpace.sm,
              children: [ThemeModeButton(), LocaleButton()],
            ),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(PerchSpace.xxl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: PerchIllustration(PerchArt.landing)),
                const SizedBox(height: PerchSpace.xl),
                Text(
                  l10n.welcomeTitle,
                  style: text.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: PerchSpace.sm),
                Text(
                  l10n.welcomeSubtitle,
                  style: text.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: PerchSpace.xxl),
                PrimaryButton(
                  expand: true,
                  onPressed: () => context.read<SessionModeCubit>().choose(
                    SessionMode.guest,
                  ),
                  child: Text(l10n.welcomeStartOnDevice),
                ),
                const SizedBox(height: PerchSpace.md),
                TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  onPressed: () => context.read<SessionModeCubit>().choose(
                    SessionMode.synced,
                  ),
                  child: Text(l10n.welcomeSignIn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
