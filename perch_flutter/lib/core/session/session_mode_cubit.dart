import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// How this device relates to the server. The app runs on the local SQLite
/// store either way — [synced] additionally keeps it converged with the
/// user's account in the background.
enum SessionMode {
  /// First run: the welcome gate asks "Start on this device" or "Sign in".
  undecided,

  /// Local-only, no account, no network — the primary, Obsidian-like mode.
  guest,

  /// Signed in; the sync service pushes the outbox and pulls deltas.
  synced,
}

/// Holds the device's [SessionMode] and persists changes. Everything below
/// the root gate is mode-agnostic: repositories are local in both modes.
class SessionModeCubit extends Cubit<SessionMode> {
  SessionModeCubit(this._prefs) : super(_stored(_prefs));

  static const _key = 'session_mode';

  final SharedPreferences _prefs;

  static SessionMode _stored(SharedPreferences prefs) {
    final raw = prefs.getString(_key);
    return SessionMode.values.asNameMap()[raw] ?? SessionMode.undecided;
  }

  Future<void> choose(SessionMode mode) async {
    await _prefs.setString(_key, mode.name);
    emit(mode);
  }
}
