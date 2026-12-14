import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../core/session/session_mode_cubit.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/sync/sync_cubit.dart';
import '../../../core/theme/tokens.dart';
import '../../auth/presentation/backup_sign_in_screen.dart';

/// Settings' "Back up & sync" block. Guest mode pitches the optional
/// backup; synced mode shows quiet status and a manual "Sync now".
class BackupSyncSection extends StatelessWidget {
  const BackupSyncSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final mode = context.watch<SessionModeCubit>().state;

    if (mode != SessionMode.synced) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.backupGuestPitch,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: PerchSpace.lg),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            icon: const Icon(Icons.cloud_upload_outlined),
            label: const Text(AppStrings.backupStart),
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
          SyncRunning() => AppStrings.backupSynced,
          SyncFailed(:final message) => message,
          SyncAccountGone() => AppStrings.errorAuth,
          SyncIdle(:final lastSyncedAt) =>
            lastSyncedAt == null
                ? AppStrings.backupNeverSynced
                : AppStrings.backupLastSynced(
                    DateFormat.yMMMd().add_jm().format(
                      lastSyncedAt.toLocal(),
                    ),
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
              title: const Text(AppStrings.backupSynced),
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
              label: const Text(AppStrings.backupSyncNow),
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
