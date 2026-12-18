import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

sealed class PlansState extends Equatable {
  const PlansState();

  @override
  List<Object?> get props => [];
}

final class PlansLoading extends PlansState {
  const PlansLoading();
}

final class PlansError extends PlansState {
  const PlansError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

final class PlansLoaded extends PlansState {
  const PlansLoaded(this.plans);

  /// Newest first, archived included (split by the getters).
  final List<ProjectWithProgress> plans;

  List<ProjectWithProgress> get active => [
    for (final p in plans)
      if (!p.project.archived) p,
  ];

  List<ProjectWithProgress> get archived => [
    for (final p in plans)
      if (p.project.archived) p,
  ];

  /// Saved so far across active plans, base currency.
  int get activeSavedMinor => active.fold(0, (sum, p) => sum + p.savedMinor);

  /// Targets of the active plans added up.
  int get activeTargetMinor =>
      active.fold(0, (sum, p) => sum + p.project.targetAmountMinor);

  @override
  List<Object?> get props => [plans];
}
