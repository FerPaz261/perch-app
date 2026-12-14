import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../domain/project_repository.dart';

sealed class PlanDetailState extends Equatable {
  const PlanDetailState();

  @override
  List<Object?> get props => [];
}

final class PlanDetailLoading extends PlanDetailState {
  const PlanDetailLoading();
}

final class PlanDetailError extends PlanDetailState {
  const PlanDetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// [plan] is null when the plan was deleted elsewhere.
final class PlanDetailLoaded extends PlanDetailState {
  const PlanDetailLoaded({required this.plan, required this.contributions});

  final ProjectWithProgress? plan;
  final List<ProjectContribution> contributions;

  @override
  List<Object?> get props => [plan, contributions];
}

/// One plan's progress and contribution history.
class PlanDetailCubit extends Cubit<PlanDetailState> {
  PlanDetailCubit(this._projects, this.projectId)
    : super(const PlanDetailLoading());

  final ProjectRepository _projects;
  final UuidValue projectId;

  Future<void> load() async {
    emit(const PlanDetailLoading());
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final results = await Future.wait<Object>([
        _projects.list(includeArchived: true),
        _projects.contributions(projectId),
      ]);
      final plans = results[0] as List<ProjectWithProgress>;
      emit(
        PlanDetailLoaded(
          plan: plans.where((p) => p.project.id == projectId).firstOrNull,
          contributions: results[1] as List<ProjectContribution>,
        ),
      );
    } on Failure catch (f) {
      if (state is! PlanDetailLoaded) emit(PlanDetailError(f.message));
    }
  }

  /// Resolves to the user-facing error message, or null on success.
  Future<String?> addContribution({
    required int amountMinor,
    required DateTime date,
    String? note,
  }) async {
    try {
      await _projects.addContribution(
        projectId: projectId,
        amountMinor: amountMinor,
        date: date,
        note: note,
      );
      await refresh();
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }

  /// Resolves like [addContribution].
  Future<String?> deleteContribution(UuidValue id) async {
    try {
      await _projects.deleteContribution(id);
      await refresh();
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }
}
