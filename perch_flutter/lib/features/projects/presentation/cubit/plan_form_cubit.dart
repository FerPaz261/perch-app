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

sealed class PlanFormState extends Equatable {
  const PlanFormState();

  @override
  List<Object?> get props => [];
}

final class PlanFormIdle extends PlanFormState {
  const PlanFormIdle();
}

final class PlanFormSubmitting extends PlanFormState {
  const PlanFormSubmitting();
}

final class PlanFormSaved extends PlanFormState {
  const PlanFormSaved(this.project);

  final Project project;

  @override
  List<Object?> get props => [project];
}

final class PlanFormDeleted extends PlanFormState {
  const PlanFormDeleted();
}

final class PlanFormError extends PlanFormState {
  const PlanFormError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Submits the plan form: create, update, or delete one plan.
class PlanFormCubit extends Cubit<PlanFormState> {
  PlanFormCubit(this._projects) : super(const PlanFormIdle());

  final ProjectRepository _projects;

  Future<void> create({
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
  }) async {
    emit(const PlanFormSubmitting());
    try {
      final project = await _projects.createProject(
        name: name,
        targetAmountMinor: targetAmountMinor,
        targetDate: targetDate,
        iconId: iconId,
        note: note,
      );
      emit(PlanFormSaved(project));
    } on Failure catch (f) {
      emit(PlanFormError(f.message));
    }
  }

  Future<void> update({
    required UuidValue id,
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
    required bool archived,
  }) async {
    emit(const PlanFormSubmitting());
    try {
      final project = await _projects.updateProject(
        id: id,
        name: name,
        targetAmountMinor: targetAmountMinor,
        targetDate: targetDate,
        iconId: iconId,
        note: note,
        archived: archived,
      );
      emit(PlanFormSaved(project));
    } on Failure catch (f) {
      emit(PlanFormError(f.message));
    }
  }

  Future<void> delete(UuidValue id) async {
    emit(const PlanFormSubmitting());
    try {
      await _projects.deleteProject(id);
      emit(const PlanFormDeleted());
    } on Failure catch (f) {
      emit(PlanFormError(f.message));
    }
  }
}
