import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The appearance preference: System (default, so a device set to dark
/// opens dark), Light or Dark. Persisted across launches, like
/// `PrivacyCubit`. High contrast still follows the system setting.
class ThemeModeCubit extends Cubit<ThemeMode> {
  ThemeModeCubit(this._prefs) : super(_parse(_prefs.getString(_key)));

  static const _key = 'theme_mode';

  final SharedPreferences _prefs;

  /// System → Light → Dark → System.
  Future<void> cycle() => set(switch (state) {
    ThemeMode.system => ThemeMode.light,
    ThemeMode.light => ThemeMode.dark,
    ThemeMode.dark => ThemeMode.system,
  });

  Future<void> set(ThemeMode mode) async {
    await _prefs.setString(_key, mode.name);
    emit(mode);
  }

  static ThemeMode _parse(String? value) => switch (value) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}
