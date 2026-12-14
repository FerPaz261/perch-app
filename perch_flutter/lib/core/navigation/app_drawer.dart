import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../features/accounts/presentation/accounts_screen.dart';
import '../../features/auth/presentation/sign_out_button.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/settings/presentation/cubit/settings_state.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/transactions/presentation/cubit/activity_cubit.dart';
import '../session/session_mode_cubit.dart';
import '../strings/app_strings.dart';
import '../sync/sync_cubit.dart';

/// Lets tab screens open the shell's modal drawer without owning it: the
/// shell provides [open]; [ShellMenuButton] consumes it. Screens keep their
/// own Scaffolds (and app bars), so `Scaffold.of` would find the wrong one.
class ShellDrawerScope extends InheritedWidget {
  const ShellDrawerScope({super.key, required this.open, required super.child});

  final VoidCallback open;

  static VoidCallback? maybeOpenOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ShellDrawerScope>()?.open;

  @override
  bool updateShouldNotify(ShellDrawerScope oldWidget) => open != oldWidget.open;
}

/// Hamburger for a tab screen's app-bar leading slot. Renders nothing when
/// no shell drawer is in scope (e.g. a screen shown outside the shell).
class ShellMenuButton extends StatelessWidget {
  const ShellMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final open = ShellDrawerScope.maybeOpenOf(context);
    if (open == null) return const SizedBox.shrink();
    return IconButton(
      icon: const Icon(Icons.menu),
      tooltip: AppStrings.menu,
      onPressed: open,
    );
  }
}

/// The shell's modal drawer: secondary destinations that used to crowd
/// every tab's app bar. Accounts and Settings push routes and refresh the
/// money cubits on return (currency, rates, or accounts may have changed);
/// sign-out appears only in synced mode, mirroring Settings. The footer
/// states quietly where the data lives.
class PerchDrawer extends StatelessWidget {
  const PerchDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final settingsState = context.watch<SettingsCubit>().state;
    final displayName = settingsState is SettingsLoaded
        ? settingsState.settings?.displayName
        : null;
    final synced =
        context.watch<SessionModeCubit>().state == SessionMode.synced;

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.appName, style: text.headlineSmall),
                  if (displayName != null && displayName.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      displayName,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: const Text(AppStrings.navAccounts),
              onTap: () => _push(context, const AccountsScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text(AppStrings.navSettings),
              onTap: () => _push(context, const SettingsScreen()),
            ),
            const Spacer(),
            if (synced) ...[
              const Divider(height: 1),
              ListTile(
                leading: Icon(Icons.logout, color: scheme.error),
                title: Text(
                  AppStrings.signOut,
                  style: text.bodyLarge?.copyWith(color: scheme.error),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  confirmSignOut(context);
                },
              ),
            ],
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 12, 28, 16),
              child: Row(
                children: [
                  Icon(
                    synced
                        ? Icons.cloud_done_outlined
                        : Icons.smartphone_outlined,
                    size: 16,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      synced ? _syncedStatus(context) : AppStrings.menuOnDevice,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _syncedStatus(BuildContext context) {
    final state = context.watch<SyncCubit>().state;
    final lastSyncedAt = switch (state) {
      SyncIdle(:final lastSyncedAt) => lastSyncedAt,
      SyncFailed(:final lastSyncedAt) => lastSyncedAt,
      SyncAccountGone(:final lastSyncedAt) => lastSyncedAt,
      SyncRunning() => null,
    };
    if (state is SyncRunning) return AppStrings.backupSynced;
    if (lastSyncedAt == null) return AppStrings.backupNeverSynced;
    return AppStrings.backupLastSynced(
      DateFormat.yMMMd().add_jm().format(lastSyncedAt.toLocal()),
    );
  }

  /// Closes the drawer, opens [screen], and refreshes the money cubits on
  /// return — a settings or account change moves every number on screen.
  /// The cubits may be gone by then: adoption or sign-out inside Settings
  /// flips the session mode, which rebuilds RootGate and disposes the shell
  /// this drawer belonged to (the fresh shell loads on its own).
  Future<void> _push(BuildContext context, Widget screen) async {
    final dashboard = context.read<DashboardCubit>();
    final activity = context.read<ActivityCubit>();
    final navigator = Navigator.of(context);
    navigator.pop();
    await navigator.push(MaterialPageRoute(builder: (_) => screen));
    await Future.wait([
      if (!dashboard.isClosed) dashboard.refresh(),
      if (!activity.isClosed) activity.refresh(),
    ]);
  }
}
