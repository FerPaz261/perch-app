import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_cubit.dart';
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
    final l10n = context.l10n;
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
    final selectedLocale =
        context.watch<LocaleCubit>().state?.languageCode ?? '';

    Widget sectionHeader(String label) => SectionHeader(label, inset: false);

    return Scaffold(
      appBar: AppBar(
        bottom: const ScrollHairline(),
        title: Text(l10n.settingsTitle),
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
              sectionHeader(l10n.profileSection),
              TextField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(labelText: l10n.displayNameLabel),
              ),
              const SizedBox(height: PerchSpace.xl),
              Text(
                l10n.baseCurrencyLabel,
                style: text.labelLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                // Selection reads from the fill; a check would squeeze labels.
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: 'HNL',
                    label: Text(l10n.currencyHnlLabel),
                  ),
                  ButtonSegment(
                    value: 'USD',
                    label: Text(l10n.currencyUsdLabel),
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
                l10n.baseCurrencyHelp,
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
                child: Text(l10n.saveProfile),
              ),
              sectionHeader(l10n.exchangeRateSection),
              TextField(
                controller: _rate,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.ratePerUnit(baseCurrency, _quoteCurrency),
                  helperText: l10n.exchangeRateHelp,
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
                child: Text(l10n.saveRate),
              ),
              sectionHeader(l10n.categoriesSection),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.category_outlined),
                title: Text(l10n.categoriesManage),
                subtitle: Text(
                  l10n.categoriesManageHint,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                ),
              ),
              sectionHeader(l10n.recurringSection),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.autorenew),
                title: Text(l10n.recurringManage),
                subtitle: Text(
                  l10n.recurringManageHint,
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
              sectionHeader(l10n.themeModeTooltip),
              SegmentedButton<ThemeMode>(
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.brightness_auto_outlined),
                    label: Text(l10n.themeSystem),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode_outlined),
                    label: Text(l10n.themeLight),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode_outlined),
                    label: Text(l10n.themeDark),
                  ),
                ],
                selected: {context.watch<ThemeModeCubit>().state},
                showSelectedIcon: false,
                onSelectionChanged: (selection) =>
                    context.read<ThemeModeCubit>().set(selection.first),
              ),
              sectionHeader(l10n.languageSection),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: '', label: Text(l10n.languageSystem)),
                  ButtonSegment(value: 'en', label: Text(l10n.languageEnglish)),
                  ButtonSegment(value: 'es', label: Text(l10n.languageSpanish)),
                ],
                selected: {selectedLocale},
                showSelectedIcon: false,
                onSelectionChanged: (selection) {
                  final code = selection.first;
                  context.read<LocaleCubit>().set(
                    code.isEmpty ? null : Locale(code),
                  );
                },
              ),
              sectionHeader(l10n.backupSection),
              const BackupSyncSection(),
              sectionHeader(l10n.dataSection),
              const DataTransferSection(),
              if (context.watch<SessionModeCubit>().state ==
                  SessionMode.synced) ...[
                sectionHeader(l10n.dangerZone),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.logout, color: scheme.error),
                  title: Text(
                    l10n.signOut,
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
                    l10n.deleteMyAccountAction,
                    style: text.bodyLarge?.copyWith(color: scheme.error),
                  ),
                  onTap: () => confirmDeleteMyAccount(context),
                ),
              ],
              if (context.watch<SessionModeCubit>().state ==
                  SessionMode.guest) ...[
                sectionHeader(l10n.dangerZone),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.restart_alt_outlined,
                    color: scheme.error,
                  ),
                  title: Text(
                    l10n.clearDeviceAction,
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
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _savingProfile = true);
    final failure = await context.read<SettingsCubit>().updateProfile(
      displayName: _name.text.trim(),
      baseCurrency: _baseCurrency ?? 'HNL',
    );
    if (!mounted) return;
    setState(() => _savingProfile = false);
    messenger.showSnackBar(
      SnackBar(content: Text(failure?.localize(l10n) ?? l10n.settingsSaved)),
    );
  }

  Future<void> _saveRate() async {
    final l10n = context.l10n;
    final rate = double.tryParse(_rate.text.trim().replaceAll(',', ''));
    if (rate == null || rate <= 0) {
      setState(() => _rateError = l10n.rateInvalid);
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
      messenger.showSnackBar(SnackBar(content: Text(l10n.rateSaved)));
    } on Failure catch (f) {
      if (!mounted) return;
      setState(() {
        _savingRate = false;
        _rateError = f.localize(l10n);
      });
    }
  }
}
