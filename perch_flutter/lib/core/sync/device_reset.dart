import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../errors/failures.dart';
import '../local/export_backup.dart';
import '../local/local_store.dart';
import '../session/session_mode_cubit.dart';
import '../strings/app_strings.dart';
import 'sync_service.dart';

/// Wipes every row from this device's local store and drops the session
/// back to [SessionMode.undecided] — the device becomes a blank slate, as
/// if freshly installed. If [exportFirst] is true, tries to save a backup
/// before wiping; an export failure (e.g. corrupted data) is surfaced but
/// never blocks the wipe, since the whole point of this flow is to end
/// with nothing left on the account it started with.
///
/// Used when the signed-in account is gone/blocked server-side
/// ([SyncAccountGone]), after the user deletes their own account, and when
/// a guest-mode user starts over (there's no account to sign out of, so
/// this is guest mode's sign-out equivalent).
Future<void> resetLocalDevice(
  BuildContext context, {
  required bool exportFirst,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final store = context.read<LocalStore>();

  if (exportFirst) {
    try {
      final exported = await exportBackupToFile(store);
      if (exported) {
        messenger.showSnackBar(
          const SnackBar(content: Text(AppStrings.exportDone)),
        );
      }
    } catch (e) {
      final failure = e is Failure ? e : failureFrom(e);
      messenger.showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }

  await store.wipeAll();
  if (!context.mounted) return;
  await context.read<SyncService>().clearCursor();
  if (!context.mounted) return;
  await context.read<SessionModeCubit>().choose(SessionMode.undecided);
}
