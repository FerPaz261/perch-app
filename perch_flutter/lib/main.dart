import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/l10n/l10n.dart';
import 'core/l10n/locale_cubit.dart';
import 'core/local/local_store.dart';
import 'core/privacy/privacy_cubit.dart';
import 'core/session/session_mode_cubit.dart';
import 'core/sync/auto_push_listener.dart';
import 'core/sync/sync_cubit.dart';
import 'core/sync/sync_service.dart';
import 'core/theme/perch_theme.dart';
import 'core/theme/text_theme.dart';
import 'core/theme/theme_mode_cubit.dart';
import 'core/theme/theme.dart';
import 'core/widgets/perch_skeleton.dart';
import 'core/widgets/web_notice_screen.dart';
import 'features/accounts/data/local_account_repository_impl.dart';
import 'features/accounts/domain/account_repository.dart';
import 'features/auth/data/serverpod_auth_repository.dart';
import 'features/auth/domain/auth_repository.dart';
import 'features/auth/presentation/root_gate.dart';
import 'features/budgets/data/local_budget_repository_impl.dart';
import 'features/budgets/domain/budget_repository.dart';
import 'features/categories/data/local_category_repository_impl.dart';
import 'features/categories/domain/category_repository.dart';
import 'features/dashboard/data/local_dashboard_repository_impl.dart';
import 'features/dashboard/domain/dashboard_repository.dart';
import 'features/projects/data/local_project_repository_impl.dart';
import 'features/projects/domain/project_repository.dart';
import 'features/recurring/data/local_recurring_repository_impl.dart';
import 'features/recurring/domain/recurring_repository.dart';
import 'features/settings/data/local_settings_repository_impl.dart';
import 'features/settings/domain/settings_repository.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/stats/data/local_stats_repository_impl.dart';
import 'features/stats/domain/stats_repository.dart';
import 'features/transactions/data/local_transaction_repository_impl.dart';
import 'features/transactions/domain/transaction_repository.dart';

/// Global Serverpod client. Only the auth gate and the sync service talk to
/// the server; every repository below runs on the device's SQLite store
/// (local-first — sync converges it with the server in synced mode).
late final Client client;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Perch is local-first (every repository reads/writes a SQLite mirror via
  // LocalStore.open below) and web has no sqlite3 WASM assets wired up, so
  // that call fails before any UI renders. Web is out of scope by design —
  // show an on-brand notice instead, touching nothing else below.
  if (kIsWeb) {
    runApp(const PerchWebNotice());
    return;
  }

  // The server URL is fetched from assets/config.json, can be overridden with
  // --dart-define=SERVER_URL=..., and defaults to http://localhost:8080/.
  final serverUrl = await getServerUrl();

  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  client.auth.initialize();

  final store = await LocalStore.open(client);
  final prefs = await SharedPreferences.getInstance();

  runApp(PerchApp(store: store, prefs: prefs));
}

class PerchApp extends StatelessWidget {
  const PerchApp({super.key, required this.store, required this.prefs});

  final LocalStore store;
  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'ABeeZee', 'Ultra');
    final theme = PerchTheme(MaterialTheme(textTheme));
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<LocalStore>.value(value: store),
        RepositoryProvider<AuthRepository>(
          create: (_) => ServerpodAuthRepository(client),
        ),
        RepositoryProvider<SyncService>(
          create: (_) => SyncService(client, store, prefs),
        ),
        RepositoryProvider<SettingsRepository>(
          create: (_) => LocalSettingsRepositoryImpl(store),
        ),
        RepositoryProvider<AccountRepository>(
          create: (_) => LocalAccountRepositoryImpl(store),
        ),
        RepositoryProvider<CategoryRepository>(
          create: (_) => LocalCategoryRepositoryImpl(store),
        ),
        RepositoryProvider<TransactionRepository>(
          create: (_) => LocalTransactionRepositoryImpl(store),
        ),
        RepositoryProvider<DashboardRepository>(
          create: (_) => LocalDashboardRepositoryImpl(store),
        ),
        RepositoryProvider<BudgetRepository>(
          create: (_) => LocalBudgetRepositoryImpl(store),
        ),
        RepositoryProvider<ProjectRepository>(
          create: (_) => LocalProjectRepositoryImpl(store),
        ),
        RepositoryProvider<RecurringRepository>(
          create: (_) => LocalRecurringRepositoryImpl(store),
        ),
        RepositoryProvider<StatsRepository>(
          create: (_) => LocalStatsRepositoryImpl(store),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SessionModeCubit(prefs)),
          BlocProvider(create: (_) => PrivacyCubit(prefs)),
          BlocProvider(create: (_) => ThemeModeCubit(prefs)),
          BlocProvider(create: (_) => LocaleCubit(prefs)),
          BlocProvider(
            create: (context) => SyncCubit(context.read<SyncService>()),
          ),
          BlocProvider(
            create: (context) =>
                SettingsCubit(context.read<SettingsRepository>()),
          ),
        ],
        child: BlocBuilder<ThemeModeCubit, ThemeMode>(
          builder: (context, themeMode) => BlocBuilder<LocaleCubit, Locale?>(
            builder: (context, locale) => MaterialApp(
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (context) => context.l10n.appName,
              locale: locale,
              localizationsDelegates: perchLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: theme.light(),
              darkTheme: theme.dark(),
              highContrastTheme: theme.lightHighContrast(),
              highContrastDarkTheme: theme.darkHighContrast(),
              themeMode: themeMode,
              // One skeleton look for every loading state, in the app's
              // own theme (not the platform's).
              builder: (context, child) => PerchSkeletonScope(child: child!),
              home: const AutoPushListener(child: RootGate()),
            ),
          ),
        ),
      ),
    );
  }
}
