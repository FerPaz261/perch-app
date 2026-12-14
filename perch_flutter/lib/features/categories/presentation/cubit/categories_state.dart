import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

sealed class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object?> get props => [];
}

final class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

final class CategoriesError extends CategoriesState {
  const CategoriesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Live categories split by kind in manual order, archived ones apart.
final class CategoriesLoaded extends CategoriesState {
  const CategoriesLoaded({
    required this.expense,
    required this.income,
    required this.archived,
    this.problem,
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

  /// A non-blocking failure (a reorder that didn't stick), shown once.
  final String? problem;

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
  List<Object?> get props => [expense, income, archived, problem];
}
