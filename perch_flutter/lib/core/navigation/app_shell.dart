import '../theme/tokens.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/accounts/domain/account_repository.dart';
import '../../features/categories/domain/category_repository.dart';
import '../../features/settings/domain/settings_repository.dart';
import '../../features/transactions/domain/transaction_repository.dart';
import '../../features/transactions/presentation/activity_screen.dart';
import '../../features/transactions/presentation/cubit/activity_cubit.dart';
import '../../features/budgets/presentation/budgets_screen.dart';
import '../../features/dashboard/domain/dashboard_repository.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/dashboard/presentation/home_screen.dart';
import '../../features/projects/presentation/plans_screen.dart';
import '../../features/recurring/domain/recurring_repository.dart';
import '../../features/stats/presentation/stats_screen.dart';
import '../../features/transactions/presentation/transaction_sheet.dart';
import '../strings/app_strings.dart';
import 'app_drawer.dart';

/// Adaptive navigation shell: bottom [NavigationBar] on phones, a
/// [NavigationRail] from 840dp (extended from 1200dp). Hosts the five main
/// destinations, the global add-transaction FAB, and the modal drawer with
/// the secondary destinations (Accounts, Settings, sign out). The
/// [ActivityCubit] lives here so the FAB can refresh the ledger no matter
/// which tab is up.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (c) => ActivityCubit(
            c.read<TransactionRepository>(),
            c.read<AccountRepository>(),
            c.read<CategoryRepository>(),
            c.read<SettingsRepository>(),
          )..load(),
        ),
        BlocProvider(
          create: (c) => DashboardCubit(
            c.read<DashboardRepository>(),
            c.read<CategoryRepository>(),
            c.read<RecurringRepository>(),
          )..load(),
        ),
      ],
      child: const _AppShellView(),
    );
  }
}

class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class _AppShellView extends StatefulWidget {
  const _AppShellView();

  @override
  State<_AppShellView> createState() => _AppShellViewState();
}

class _AppShellViewState extends State<_AppShellView> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  static const _destinations = [
    _Destination(AppStrings.navHome, Icons.home_outlined, Icons.home),
    _Destination(
      AppStrings.navActivity,
      Icons.receipt_long_outlined,
      Icons.receipt_long,
    ),
    _Destination(
      AppStrings.navBudgets,
      Icons.pie_chart_outline,
      Icons.pie_chart,
    ),
    _Destination(AppStrings.navPlans, Icons.flag_outlined, Icons.flag),
    _Destination(AppStrings.navStats, Icons.insights_outlined, Icons.insights),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final useRail = width >= 840;
    final body = IndexedStack(
      index: _selectedIndex,
      children: [
        HomeScreen(
          onOpenActivity: () => _onDestinationSelected(1),
          onOpenBudgets: () => _onDestinationSelected(2),
        ),
        const ActivityScreen(),
        const BudgetsScreen(),
        const PlansScreen(),
        const StatsScreen(),
      ],
    );

    return ShellDrawerScope(
      open: _openDrawer,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: const PerchDrawer(),
        body: useRail
            ? Row(
                children: [
                  NavigationRail(
                    extended: width >= 1200,
                    labelType: width >= 1200
                        ? NavigationRailLabelType.none
                        : NavigationRailLabelType.all,
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _onDestinationSelected,
                    destinations: [
                      for (final d in _destinations)
                        NavigationRailDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selectedIcon),
                          label: Text(d.label),
                        ),
                    ],
                  ),
                  const VerticalDivider(width: PerchStroke.hairline),
                  Expanded(child: body),
                ],
              )
            : body,
        bottomNavigationBar: useRail
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Divider(height: PerchStroke.hairline),
                  NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _onDestinationSelected,
                    destinations: [
                      for (final d in _destinations)
                        NavigationDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selectedIcon),
                          label: d.label,
                        ),
                    ],
                  ),
                ],
              ),
        floatingActionButton: useRail
            ? FloatingActionButton.extended(
                tooltip: AppStrings.addTransaction,
                onPressed: _onAddTransaction,
                icon: const Icon(Icons.add),
                label: const Text(AppStrings.addShort),
              )
            : FloatingActionButton(
                tooltip: AppStrings.addTransaction,
                onPressed: _onAddTransaction,
                child: const Icon(Icons.add),
              ),
      ),
    );
  }

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  Future<void> _onAddTransaction() async {
    final activity = context.read<ActivityCubit>();
    final dashboard = context.read<DashboardCubit>();
    final changed = await showTransactionSheet(context);
    if (changed == true) {
      await Future.wait([
        if (!activity.isClosed) activity.refresh(),
        if (!dashboard.isClosed) dashboard.refresh(),
      ]);
    }
  }
}
