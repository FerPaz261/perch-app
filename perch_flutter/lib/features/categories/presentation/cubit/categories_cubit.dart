import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../../../core/strings/app_strings.dart';
import '../../domain/category_repository.dart';
import 'categories_state.dart';

/// The category manager list: loads every category and persists drag
/// reorders within a kind.
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._categories) : super(const CategoriesLoading());

  final CategoryRepository _categories;

  Future<void> load() async {
    emit(const CategoriesLoading());
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final all = await _categories.list(includeArchived: true);
      emit(CategoriesLoaded.from(all));
    } on Failure catch (f) {
      if (state is! CategoriesLoaded) emit(CategoriesError(f.message));
    }
  }

  /// Moves one row within [kind] to its final index [newIndex] (as
  /// `onReorderItem` reports it) and saves the new order. The list moves at once; a failed save snaps it back.
  Future<void> reorder(CategoryKind kind, int oldIndex, int newIndex) async {
    final s = state;
    if (s is! CategoriesLoaded) return;
    final ordered = [...s.ofKind(kind)];
    if (newIndex == oldIndex) return;
    ordered.insert(newIndex, ordered.removeAt(oldIndex));
    final next = s.withKind(kind, ordered);
    emit(next);
    try {
      await _categories.reorder(next.orderedIds);
    } on Failure {
      final all = await _categories.list(includeArchived: true);
      final reloaded = CategoriesLoaded.from(all);
      emit(
        CategoriesLoaded(
          expense: reloaded.expense,
          income: reloaded.income,
          archived: reloaded.archived,
          problem: AppStrings.categoriesReorderFailed,
        ),
      );
    }
  }
}
