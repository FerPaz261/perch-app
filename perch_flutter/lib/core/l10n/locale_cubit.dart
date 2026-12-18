import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The language preference: null follows the system locale (falling back to
/// English), or an explicit `en` / `es` override persisted across launches.
class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit(this._prefs) : super(_parse(_prefs.getString(_key)));

  static const _key = 'app_locale';

  final SharedPreferences _prefs;

  /// System → English → Español → System.
  Future<void> cycle() => set(switch (state?.languageCode) {
    null => const Locale('en'),
    'en' => const Locale('es'),
    _ => null,
  });

  Future<void> set(Locale? locale) async {
    if (locale == null) {
      await _prefs.remove(_key);
    } else {
      await _prefs.setString(_key, locale.languageCode);
    }
    emit(locale);
  }

  static Locale? _parse(String? value) => switch (value) {
    'en' => const Locale('en'),
    'es' => const Locale('es'),
    _ => null,
  };
}
