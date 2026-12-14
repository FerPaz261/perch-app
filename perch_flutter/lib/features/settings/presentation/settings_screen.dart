import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/session/session_mode_cubit.dart';
import '../../auth/presentation/clear_device_button.dart';
import '../../auth/presentation/delete_account_button.dart';
import '../../auth/presentation/sign_out_button.dart';
import '../../recurring/presentation/recurring_rules_screen.dart';
import '../../categories/presentation/categories_screen.dart';
import '../domain/settings_repository.dart';
import 'backup_sync_section.dart';
import 'cubit/settings_cubit.dart';
import 'data_transfer_section.dart';
import 'cubit/settings_state.dart';
import '../../../core/theme/theme_mode_cubit.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/form_errors.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/widgets/section_header.dart';

/// Settings screen: profile (name and base currency), exchange rate,
/// recurring entries, appearance, backup & sync, JSON export/import, and
/// destructive account actions.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _name = TextEditingController();
  final _rate = TextEditingController();
  String? _baseCurrency;
  String? _rateError;
  bool _savingProfile = false;
  bool _savingRate = false;
  bool _seeded = false;

  @override
  void initState() {
    super.initState();
    _loadRate();
  }

  @override
  void dispose() {
    _name.dispose();
    _rate.dispose();
    super.dispose();
  }

  String get _quoteCurrency => _baseCurrency == 'USD' ? 'HNL' : 'USD';

  Future<void> _loadRate() async {
    try {
      final rates = await context
          .read<SettingsRepository>()
          .listExchangeRates();
      if (!mounted) return;
      final quote = _quoteCurrency;
      final rate = rates.where((r) => r.quoteCurrency == quote).firstOrNull;
      if (rate != null) {
        _rate.text = rate.rate.toString();
      }
    } on Failure {
      // The field just starts empty; saving surfaces any real problem.
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final settingsState = context.watch<SettingsCubit>().state;
    final settings = settingsState is SettingsLoaded
        ? settingsState.settings
        : null;
    if (!_seeded && settings != null) {
      _seeded = true;
      _name.text = settings.displayName;
      _baseCurrency = settings.baseCurrency;
    }
    final baseCurrency = _baseCurrency ?? settings?.baseCurrency ?? 'HNL';

    Widget sectionHeader(String label) => SectionHeader(label, inset: false);

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        title: const Text(AppStrings.settingsTitle),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PerchLayout.listMaxWidth,
          ),
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              PerchSpace.marginOf(context),
              0,
              PerchSpace.marginOf(context),
              PerchSpace.xxxl,
            ),
            children: [
              sectionHeader(AppStrings.profileSection),
              TextField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: AppStrings.displayNameLabel,
                ),
              ),
              const SizedBox(height: PerchSpace.xl),
              Text(
                AppStrings.baseCurrencyLabel,
                style: text.labelLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                // Selection reads from the fill; a check would squeeze labels.
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: 'HNL',
                    label: Text(AppStrings.currencyHnlLabel),
                  ),
                  ButtonSegment(
                    value: 'USD',
                    label: Text(AppStrings.currencyUsdLabel),
                  ),
                ],
                selected: {baseCurrency},
                onSelectionChanged: (selection) => setState(() {
                  _baseCurrency = selection.first;
                  _loadRate();
                }),
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.baseCurrencyHelp,
                style: text.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: PerchSpace.lg),
              OutlinedButton(
                onPressed: _savingProfile ? null : _saveProfile,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text(AppStrings.saveProfile),
              ),
              sectionHeader(AppStrings.exchangeRateSection),
              TextField(
                controller: _rate,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: AppStrings.ratePerUnit(
                    baseCurrency,
                    _quoteCurrency,
                  ),
                  helperText: AppStrings.exchangeRateHelp,
                  helperMaxLines: 2,
                  error: FieldError.of(_rateError),
                ),
              ),
              const SizedBox(height: PerchSpace.lg),
              OutlinedButton(
                onPressed: _savingRate ? null : _saveRate,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text(AppStrings.saveRate),
              ),
              sectionHeader(AppStrings.categoriesSection),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.category_outlined),
                title: const Text(AppStrings.categoriesManage),
                subtitle: Text(
                  AppStrings.categoriesManageHint,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                ),
              ),
              sectionHeader(AppStrings.recurringSection),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.autorenew),
                title: const Text(AppStrings.recurringManage),
                subtitle: Text(
                  AppStrings.recurringManageHint,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const RecurringRulesScreen(),
                  ),
                ),
              ),
              sectionHeader(AppStrings.themeModeTooltip),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: Icon(Icons.brightness_auto_outlined),
                    label: Text(AppStrings.themeSystem),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: Icon(Icons.light_mode_outlined),
                    label: Text(AppStrings.themeLight),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: Icon(Icons.dark_mode_outlined),
                    label: Text(AppStrings.themeDark),
                  ),
                ],
                selected: {context.watch<ThemeModeCubit>().state},
                showSelectedIcon: false,
                onSelectionChanged: (selection) =>
                    context.read<ThemeModeCubit>().set(selection.first),
              ),
              sectionHeader(AppStrings.backupSection),
              const BackupSyncSection(),
              sectionHeader(AppStrings.dataSection),
              const DataTransferSection(),
              if (context.watch<SessionModeCubit>().state ==
                  SessionMode.synced) ...[
                sectionHeader(AppStrings.dangerZone),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.logout, color: scheme.error),
                  title: Text(
                    AppStrings.signOut,
                    style: text.bodyLarge?.copyWith(color: scheme.error),
                  ),
                  onTap: () => confirmSignOut(context),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.delete_forever_outlined,
                    color: scheme.error,
                  ),
                  title: Text(
                    AppStrings.deleteMyAccountAction,
                    style: text.bodyLarge?.copyWith(color: scheme.error),
                  ),
                  onTap: () => confirmDeleteMyAccount(context),
                ),
              ],
              if (context.watch<SessionModeCubit>().state ==
                  SessionMode.guest) ...[
                sectionHeader(AppStrings.dangerZone),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.restart_alt_outlined,
                    color: scheme.error,
                  ),
                  title: Text(
                    AppStrings.clearDeviceAction,
                    style: text.bodyLarge?.copyWith(color: scheme.error),
                  ),
                  onTap: () => confirmClearDevice(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveProfile() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _savingProfile = true);
    final error = await context.read<SettingsCubit>().updateProfile(
      displayName: _name.text.trim(),
      baseCurrency: _baseCurrency ?? 'HNL',
    );
    if (!mounted) return;
    setState(() => _savingProfile = false);
    messenger.showSnackBar(
      SnackBar(content: Text(error ?? AppStrings.settingsSaved)),
    );
  }

  Future<void> _saveRate() async {
    final rate = double.tryParse(_rate.text.trim().replaceAll(',', ''));
    if (rate == null || rate <= 0) {
      setState(() => _rateError = AppStrings.rateInvalid);
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final repository = context.read<SettingsRepository>();
    setState(() {
      _rateError = null;
      _savingRate = true;
    });
    try {
      await repository.setExchangeRate(
        quoteCurrency: _quoteCurrency,
        rate: rate,
      );
      if (!mounted) return;
      setState(() => _savingRate = false);
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.rateSaved)),
      );
    } on Failure catch (f) {
      if (!mounted) return;
      setState(() {
        _savingRate = false;
        _rateError = f.message;
      });
    }
  }
}
