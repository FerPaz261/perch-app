import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/session/session_mode_cubit.dart';
import '../../../core/sync/sync_cubit.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/dates.dart';
import '../../auth/presentation/backup_sign_in_screen.dart';

/// Settings' "Back up & sync" block. Guest mode pitches the optional
/// backup; synced mode shows quiet status and a manual "Sync now".
class BackupSyncSection extends StatelessWidget {
  const BackupSyncSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final mode = context.watch<SessionModeCubit>().state;

    if (mode != SessionMode.synced) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.backupGuestPitch,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: PerchSpace.lg),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            icon: const Icon(Icons.cloud_upload_outlined),
            label: Text(l10n.backupStart),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BackupSignInScreen()),
            ),
          ),
        ],
      );
    }

    return BlocBuilder<SyncCubit, SyncState>(
      builder: (context, state) {
        final syncing = state is SyncRunning;
        final failed = state is SyncFailed || state is SyncAccountGone;
        final subtitle = switch (state) {
          SyncRunning() => l10n.backupSynced,
          SyncFailed(:final failure) => failure.localize(l10n),
          SyncAccountGone() => l10n.errorAuth,
          SyncIdle(:final lastSyncedAt) =>
            lastSyncedAt == null
                ? l10n.backupNeverSynced
                : l10n.backupLastSynced(
                    Dates.dateTime(context, lastSyncedAt.toLocal()),
                  ),
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                failed ? Icons.cloud_off_outlined : Icons.cloud_done_outlined,
                color: failed ? scheme.error : null,
              ),
              title: Text(l10n.backupSynced),
              subtitle: Text(
                subtitle,
                style: text.bodySmall?.copyWith(
                  color: failed ? scheme.error : scheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: PerchSpace.sm),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.sync),
              label: Text(l10n.backupSyncNow),
              onPressed: syncing
                  ? null
                  : () => context.read<SyncCubit>().syncNow(),
            ),
          ],
        );
      },
    );
  }
}
