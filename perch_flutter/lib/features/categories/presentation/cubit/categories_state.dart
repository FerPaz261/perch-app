import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

sealed class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object?> get props => [];
}

final class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

final class CategoriesError extends CategoriesState {
  const CategoriesError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// Live categories split by kind in manual order, archived ones apart.
final class CategoriesLoaded extends CategoriesState {
  const CategoriesLoaded({
    required this.expense,
    required this.income,
    required this.archived,
    this.reorderFailed = false,
  });

  factory CategoriesLoaded.from(List<Category> all) => CategoriesLoaded(
    expense: [
      for (final c in all)
        if (!c.archived && c.kind == CategoryKind.expense) c,
    ],
    income: [
      for (final c in all)
        if (!c.archived && c.kind == CategoryKind.income) c,
    ],
    archived: [
      for (final c in all)
        if (c.archived) c,
    ],
  );

  final List<Category> expense;
  final List<Category> income;
  final List<Category> archived;

  /// True when a reorder save failed and the list snapped back.
  final bool reorderFailed;

  List<Category> ofKind(CategoryKind kind) =>
      kind == CategoryKind.expense ? expense : income;

  /// The full order persisted on reorder: expense, income, then archived.
  List<UuidValue> get orderedIds => [
    for (final c in [...expense, ...income, ...archived]) c.id!,
  ];

  CategoriesLoaded withKind(CategoryKind kind, List<Category> ordered) =>
      CategoriesLoaded(
        expense: kind == CategoryKind.expense ? ordered : expense,
        income: kind == CategoryKind.income ? ordered : income,
        archived: archived,
      );

  @override
  List<Object?> get props => [expense, income, archived, reorderFailed];
}
