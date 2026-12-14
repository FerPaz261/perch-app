import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../domain/category_repository.dart';

/// How the sheet finished.
enum CategoryOutcome { saved, archived, deleted, merged }

final class CategoryFormState extends Equatable {
  const CategoryFormState({
    this.usage,
    this.mergeTargets = const [],
    this.busy = false,
    this.nameError,
    this.problem,
    this.outcome,
    this.result,
  });

  /// What uses the category being edited; null for a new one, or until
  /// loaded. Decides Delete vs Archive/Merge.
  final CategoryUsage? usage;

  /// Live categories of the same kind, for Merge.
  final List<Category> mergeTargets;

  final bool busy;

  /// Name validation (empty, duplicate) shown under the field.
  final String? nameError;

  /// Any other refused action, shown above the actions.
  final String? problem;

  final CategoryOutcome? outcome;

  /// The saved category, or the merge target.
  final Category? result;

  bool get inUse =>
      usage != null && (usage!.entryCount > 0 || usage!.ruleCount > 0);

  CategoryFormState copyWith({
    CategoryUsage? usage,
    List<Category>? mergeTargets,
    bool? busy,
    String? nameError,
    String? problem,
    bool clearErrors = false,
    CategoryOutcome? outcome,
    Category? result,
  }) => CategoryFormState(
    usage: usage ?? this.usage,
    mergeTargets: mergeTargets ?? this.mergeTargets,
    busy: busy ?? this.busy,
    nameError: clearErrors ? nameError : (nameError ?? this.nameError),
    problem: clearErrors ? problem : (problem ?? this.problem),
    outcome: outcome ?? this.outcome,
    result: result ?? this.result,
  );

  @override
  List<Object?> get props => [
    usage?.entryCount,
    usage?.ruleCount,
    usage?.hasBudget,
    mergeTargets,
    busy,
    nameError,
    problem,
    outcome,
    result,
  ];
}

/// Backs the create/edit category sheet.
class CategoryFormCubit extends Cubit<CategoryFormState> {
  CategoryFormCubit(this._categories, {this.existing})
    : super(const CategoryFormState());

  final CategoryRepository _categories;
  final Category? existing;

  /// For an existing category: what uses it and where it could merge.
  Future<void> load() async {
    final category = existing;
    if (category == null) return;
    try {
      final results = await Future.wait<Object>([
        _categories.usage(category.id!),
        _categories.list(includeArchived: false),
      ]);
      emit(
        state.copyWith(
          usage: results[0] as CategoryUsage,
          mergeTargets: [
            for (final c in results[1] as List<Category>)
              if (c.kind == category.kind && c.id != category.id) c,
          ],
        ),
      );
    } on Failure catch (f) {
      emit(state.copyWith(problem: f.message));
    }
  }

  Future<void> save({
    required String name,
    required String iconId,
    required CategoryKind kind,
  }) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true, clearErrors: true));
    try {
      final category = existing;
      final saved = category == null
          ? await _categories.createCategory(
              name: name,
              iconId: iconId,
              kind: kind,
            )
          : await _categories.updateCategory(
              id: category.id!,
              name: name,
              iconId: iconId,
              archived: category.archived,
            );
      emit(
        state.copyWith(
          busy: false,
          outcome: CategoryOutcome.saved,
          result: saved,
        ),
      );
    } on ValidationFailure catch (f) {
      emit(state.copyWith(busy: false, nameError: f.message));
    } on Failure catch (f) {
      emit(state.copyWith(busy: false, problem: f.message));
    }
  }

  /// Archives or unarchives with the name and icon as currently typed.
  Future<void> setArchived({
    required bool archived,
    required String name,
    required String iconId,
  }) => _run(
    archived ? CategoryOutcome.archived : CategoryOutcome.saved,
    () => _categories.updateCategory(
      id: existing!.id!,
      name: name,
      iconId: iconId,
      archived: archived,
    ),
  );

  Future<void> delete() => _run(CategoryOutcome.deleted, () async {
    await _categories.deleteCategory(existing!.id!);
    return null;
  });

  Future<void> merge(Category target) => _run(
    CategoryOutcome.merged,
    () => _categories.mergeCategory(
      sourceId: existing!.id!,
      targetId: target.id!,
    ),
  );

  Future<void> _run(
    CategoryOutcome outcome,
    Future<Category?> Function() action,
  ) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true, clearErrors: true));
    try {
      final result = await action();
      emit(state.copyWith(busy: false, outcome: outcome, result: result));
    } on ValidationFailure catch (f) {
      // Archive/unarchive re-validates the name (empty, duplicate).
      emit(
        state.copyWith(
          busy: false,
          nameError:
              outcome == CategoryOutcome.archived ||
                  outcome == CategoryOutcome.saved
              ? f.message
              : null,
          problem:
              outcome == CategoryOutcome.archived ||
                  outcome == CategoryOutcome.saved
              ? null
              : f.message,
        ),
      );
    } on Failure catch (f) {
      emit(state.copyWith(busy: false, problem: f.message));
    }
  }
}
