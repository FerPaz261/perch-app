import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../../settings/domain/settings_repository.dart';
import 'onboarding_state.dart';

/// Drives the two-step first-run onboarding form and submits it via
/// [SettingsRepository.bootstrap]. Validation (non-empty trimmed name, a
/// supported currency) lives here, not in the widgets.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._repository) : super(const OnboardingInProgress());

  final SettingsRepository _repository;

  void nameChanged(String displayName) {
    emit(
      OnboardingInProgress(displayName: displayName, currency: state.currency),
    );
  }

  void currencyChanged(OnboardingCurrency currency) {
    emit(
      OnboardingInProgress(displayName: state.displayName, currency: currency),
    );
  }

  Future<void> submit({String languageCode = 'en'}) async {
    final displayName = state.displayName.trim();
    final currency = state.currency;

    if (displayName.isEmpty) {
      emit(
        OnboardingError(
          displayName: state.displayName,
          currency: currency,
          failure: const OnboardingNameRequiredFailure(),
        ),
      );
      return;
    }

    emit(OnboardingSubmitting(displayName: displayName, currency: currency));
    try {
      final settings = await _repository.bootstrap(
        displayName: displayName,
        baseCurrency: currency.code,
        languageCode: languageCode,
      );
      emit(
        OnboardingSuccess(
          displayName: displayName,
          currency: currency,
          settings: settings,
        ),
      );
    } on Failure catch (failure) {
      emit(
        OnboardingError(
          displayName: displayName,
          currency: currency,
          failure: failure,
        ),
      );
    }
  }
}
