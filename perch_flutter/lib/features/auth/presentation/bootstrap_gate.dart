import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/navigation/app_shell.dart';
import '../../../core/widgets/empty_state.dart';
import '../../onboarding/presentation/onboarding_screen.dart';
import '../../settings/presentation/cubit/settings_cubit.dart';
import '../../settings/presentation/cubit/settings_state.dart';
import '../../../core/widgets/perch_skeleton.dart';

/// Shown once the user is signed in. Loads their settings and routes to
/// onboarding (first run), the app shell (settings exist), or an error
/// state with retry. [onCancel], when given, lets onboarding be abandoned
/// (e.g. returning to the first-run welcome choice).
class BootstrapGate extends StatefulWidget {
  const BootstrapGate({super.key, this.onCancel});

  final VoidCallback? onCancel;

  @override
  State<BootstrapGate> createState() => _BootstrapGateState();
}

class _BootstrapGateState extends State<BootstrapGate> {
  @override
  void initState() {
    super.initState();
    context.read<SettingsCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        return switch (state) {
          SettingsInitial() || SettingsLoading() => const LoadingScaffold(),
          SettingsError(:final failure) => Scaffold(
            body: EmptyState(
              icon: Icons.cloud_off_outlined,
              title: l10n.bootstrapErrorTitle,
              message: failure.localize(l10n),
              action: FilledButton(
                onPressed: () => context.read<SettingsCubit>().load(),
                child: Text(l10n.retry),
              ),
            ),
          ),
          SettingsLoaded(settings: null) => OnboardingScreen(
            onDone: () => context.read<SettingsCubit>().load(),
            onCancel: widget.onCancel,
          ),
          SettingsLoaded() => const AppShell(),
        };
      },
    );
  }
}
