import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/settings_repository.dart';
import 'settings_state.dart';

/// Loads the signed-in user's settings on demand. A null [UserSettings] in
/// [SettingsLoaded] means first-run onboarding hasn't completed yet.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repository) : super(const SettingsInitial());

  final SettingsRepository _repository;

  Future<void> load() async {
    emit(const SettingsLoading());
    try {
      final settings = await _repository.getSettings();
      emit(SettingsLoaded(settings));
    } on Failure catch (failure) {
      emit(SettingsError(failure.message));
    }
  }

  /// Saves the profile; resolves to the user-facing error message when it
  /// fails, null on success.
  Future<String?> updateProfile({
    required String displayName,
    required String baseCurrency,
  }) async {
    try {
      final settings = await _repository.updateSettings(
        displayName: displayName,
        baseCurrency: baseCurrency,
      );
      emit(SettingsLoaded(settings));
      return null;
    } on Failure catch (failure) {
      return failure.message;
    }
  }
}
