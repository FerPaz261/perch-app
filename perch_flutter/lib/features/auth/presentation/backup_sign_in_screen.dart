import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/session/session_mode_cubit.dart';
import '../../../core/sync/sync_cubit.dart';
import '../../../main.dart';
import 'widgets/auth_form_parts.dart';
import 'widgets/log_in_form.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/perch_skeleton.dart';
import '../../../core/theme/tokens.dart';

/// Guest -> account adoption: sign in (or create an account), confirm, and
/// move this device's data into it. On success the device flips to synced
/// mode; on failure it signs back out and stays guest, data untouched.
class BackupSignInScreen extends StatefulWidget {
  const BackupSignInScreen({super.key});

  @override
  State<BackupSignInScreen> createState() => _BackupSignInScreenState();
}

class _BackupSignInScreenState extends State<BackupSignInScreen> {
  bool _adopting = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        scrolledUnderElevation: 0,
        title: Text(l10n.backupSection),
      ),
      body: SafeArea(
        child: Center(
          child: _adopting
              ? const FormSkeleton(fields: 2)
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(PerchSpace.xl),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: authFormMaxWidth,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthIntro(l10n.backupSignInSubtitle),
                        const SizedBox(height: PerchSpace.xl),
                        LogInForm(onSignedIn: _onAuthenticated),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _onAuthenticated() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.backupAdoptTitle),
        content: Text(l10n.backupAdoptMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.backupAdoptConfirm),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (confirmed != true) {
      await client.auth.signOutDevice();
      return;
    }

    setState(() => _adopting = true);
    final syncCubit = context.read<SyncCubit>();
    final sessionMode = context.read<SessionModeCubit>();
    final navigator = Navigator.of(context);
    final adopted = await syncCubit.adopt();
    if (!mounted) return;
    if (adopted) {
      await sessionMode.choose(SessionMode.synced);
      navigator.pop();
      return;
    }
    // Adoption failed (network/server error): stay guest and sign back out
    // so the device's state remains consistent.
    await client.auth.signOutDevice();
    if (!mounted) return;
    setState(() => _adopting = false);
    final state = syncCubit.state;
    if (state is SyncFailed) {
      _showSnackBar(state.failure.localize(context.l10n), isError: true);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    final colors = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colors.error : null,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
