import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

/// Currencies offered during first-run onboarding. HNL is the recommended
/// default per Perch's positioning (Honduras-first, USD editable later).
enum OnboardingCurrency {
  hnl('HNL'),
  usd('USD');

  const OnboardingCurrency(this.code);

  final String code;
}

sealed class OnboardingState extends Equatable {
  const OnboardingState({
    required this.displayName,
    required this.currency,
  });

  /// The in-progress display name, kept across states so the form never
  /// loses what the user typed.
  final String displayName;

  /// The in-progress currency choice.
  final OnboardingCurrency currency;

  @override
  List<Object?> get props => [displayName, currency];
}

final class OnboardingInProgress extends OnboardingState {
  const OnboardingInProgress({
    super.displayName = '',
    super.currency = OnboardingCurrency.hnl,
  });
}

final class OnboardingSubmitting extends OnboardingState {
  const OnboardingSubmitting({
    required super.displayName,
    required super.currency,
  });
}

final class OnboardingSuccess extends OnboardingState {
  const OnboardingSuccess({
    required super.displayName,
    required super.currency,
    required this.settings,
  });

  final UserSettings settings;

  @override
  List<Object?> get props => [...super.props, settings];
}

final class OnboardingError extends OnboardingState {
  const OnboardingError({
    required super.displayName,
    required super.currency,
    required this.failure,
  });

  final Failure failure;

  @override
  List<Object?> get props => [...super.props, failure];
}
