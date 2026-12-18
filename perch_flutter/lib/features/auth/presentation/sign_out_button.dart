import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/local/local_store.dart';
import '../../../core/session/session_mode_cubit.dart';
import '../../../core/sync/sync_service.dart';
import '../../../main.dart';

enum _SignOutChoice { keepData, clearData }

/// Asks, then signs the user out of this device. The account and its data
/// stay safely on the server either way — the choice is only about the
/// local copy: [_SignOutChoice.keepData] flips back to guest mode with the
/// local store intact (today's default), [_SignOutChoice.clearData] wipes
/// it too and drops the device back to the welcome screen, as if freshly
/// installed. Lives in the auth feature — the one place allowed to talk to
/// the client directly.
Future<void> confirmSignOut(BuildContext context) async {
  final l10n = context.l10n;
  final sessionMode = context.read<SessionModeCubit>();
  final syncService = context.read<SyncService>();
  final store = context.read<LocalStore>();
  final messenger = ScaffoldMessenger.of(context);
  final colors = Theme.of(context).colorScheme;
  final choice = await showDialog<_SignOutChoice>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.signOutTitle),
      content: Text(l10n.signOutMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(l10n.cancel),
        ),
        OutlinedButton(
          onPressed: () =>
              Navigator.of(dialogContext).pop(_SignOutChoice.clearData),
          style: OutlinedButton.styleFrom(foregroundColor: colors.error),
          child: Text(l10n.signOutClearData),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(dialogContext).pop(_SignOutChoice.keepData),
          child: Text(l10n.signOutKeepData),
        ),
      ],
    ),
  );
  if (choice == null) return;

  await client.auth.signOutDevice();
  await syncService.clearCursor();

  if (choice == _SignOutChoice.clearData) {
    await store.wipeAll();
    await sessionMode.choose(SessionMode.undecided);
    messenger.showSnackBar(SnackBar(content: Text(l10n.signOutClearedDone)));
  } else {
    await sessionMode.choose(SessionMode.guest);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.syncSignedOutKeepCopy)),
    );
  }
}
