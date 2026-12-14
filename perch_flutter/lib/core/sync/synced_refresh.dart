import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../session/session_mode_cubit.dart';
import 'sync_cubit.dart';

/// Wraps a screen's pull-to-refresh so it pulls the server delta first,
/// then reloads local state — otherwise a `RefreshIndicator` only ever
/// re-reads this device's own SQLite mirror and a change pushed from
/// another device never shows up. No-ops the sync half in guest mode
/// (nothing to pull from).
Future<void> Function() syncedRefresh(
  BuildContext context,
  Future<void> Function() localRefresh,
) {
  return () async {
    if (context.read<SessionModeCubit>().state == SessionMode.synced) {
      await context.read<SyncCubit>().syncNow();
    }
    if (!context.mounted) return;
    await localRefresh();
  };
}
