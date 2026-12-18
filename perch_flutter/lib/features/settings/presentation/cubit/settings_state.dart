import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

sealed class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

final class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

final class SettingsLoading extends SettingsState {
  const SettingsLoading();
}

/// [settings] is null when first-run onboarding hasn't completed yet.
final class SettingsLoaded extends SettingsState {
  const SettingsLoaded(this.settings);

  final UserSettings? settings;

  @override
  List<Object?> get props => [settings];
}

final class SettingsError extends SettingsState {
  const SettingsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
