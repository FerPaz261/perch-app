import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/local/local_store.dart';
import '../../../core/session/session_mode_cubit.dart';
import '../../../core/sync/device_reset.dart';
import '../../../core/sync/sync_cubit.dart';
import '../../../core/sync/sync_service.dart';
import '../../../core/widgets/empty_state.dart';
import '../../recurring/data/local_recurrence.dart';
import 'bootstrap_gate.dart';
import 'sign_in_screen.dart';
import 'welcome_screen.dart';
import '../../../core/widgets/perch_skeleton.dart';

/// Routes the app by session mode. Everything below runs on the local
/// store either way; the difference is only who else sees the data.
class RootGate extends StatelessWidget {
  const RootGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionModeCubit, SessionMode>(
      builder: (context, mode) {
        return switch (mode) {
          SessionMode.undecided => const WelcomeScreen(),
          SessionMode.guest => _GuestLaunch(
            child: BootstrapGate(
              // Not committed to guest mode until account creation is
              // done, so cancelling returns to the welcome choice.
              onCancel: () => context.read<SessionModeCubit>().choose(
                SessionMode.undecided,
              ),
            ),
          ),
          SessionMode.synced => BlocListener<SyncCubit, SyncState>(
            listenWhen: (previous, current) => current is SyncAccountGone,
            listener: (context, state) => _handleAccountGone(context),
            child: SignInScreen(
              // Not signed in yet, so "I have an account" is still
              // reversible: back returns to the welcome choice.
              onBack: () => context.read<SessionModeCubit>().choose(
                SessionMode.undecided,
              ),
              child: const _SyncedLaunch(child: BootstrapGate()),
            ),
          ),
        };
      },
    );
  }
}

/// The signed-in account was deleted or blocked server-side: this device's
/// token is now dead. There is no "cancel" — the account it belonged to no
/// longer accepts it — so the only choice is whether to export first.
Future<void> _handleAccountGone(BuildContext context) async {
  final l10n = context.l10n;
  final exportFirst = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.accountGoneTitle),
      content: Text(l10n.accountGoneMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.accountGoneSkipExport),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.accountGoneExportFirst),
        ),
      ],
    ),
  );
  if (!context.mounted) return;
  await resetLocalDevice(context, exportFirst: exportFirst ?? false);
}

/// In local-only (guest) mode, catch up any due `autoPost` rules on launch
/// before showing the app. Failures never block startup; due rules simply
/// catch up on the next launch.
class _GuestLaunch extends StatefulWidget {
  const _GuestLaunch({required this.child});

  final Widget child;

  @override
  State<_GuestLaunch> createState() => _GuestLaunchState();
}

class _GuestLaunchState extends State<_GuestLaunch> {
  bool _caughtUp = false;

  @override
  void initState() {
    super.initState();
    _catchUp();
  }

  Future<void> _catchUp() async {
    try {
      await runLocalRecurringCatchUp(context.read<LocalStore>());
    } catch (_) {
      // Rules stay due; the Home confirmations still surface them.
    }
    if (mounted) setState(() => _caughtUp = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_caughtUp) {
      return const LoadingScaffold();
    }
    return widget.child;
  }
}

/// Synced mode: on a fresh device (no pull cursor yet) the first sync must
/// land before BootstrapGate decides between onboarding and the shell —
/// otherwise it kicks off a background sync and shows the app immediately.
class _SyncedLaunch extends StatefulWidget {
  const _SyncedLaunch({required this.child});

  final Widget child;

  @override
  State<_SyncedLaunch> createState() => _SyncedLaunchState();
}

class _SyncedLaunchState extends State<_SyncedLaunch> {
  late final bool _blockingFirstSync;

  @override
  void initState() {
    super.initState();
    _blockingFirstSync = context.read<SyncService>().lastPullCursor == null;
    context.read<SyncCubit>().syncNow();
  }

  @override
  Widget build(BuildContext context) {
    if (!_blockingFirstSync) return widget.child;
    return BlocBuilder<SyncCubit, SyncState>(
      builder: (context, state) {
        if (context.read<SyncService>().lastPullCursor != null) {
          return widget.child;
        }
        if (state is SyncFailed) {
          final l10n = context.l10n;
          return Scaffold(
            body: EmptyState(
              icon: Icons.cloud_off_outlined,
              title: l10n.bootstrapErrorTitle,
              message: state.failure.localize(l10n),
              action: FilledButton(
                onPressed: () => context.read<SyncCubit>().syncNow(),
                child: Text(l10n.retry),
              ),
            ),
          );
        }
        return const LoadingScaffold();
      },
    );
  }
}
