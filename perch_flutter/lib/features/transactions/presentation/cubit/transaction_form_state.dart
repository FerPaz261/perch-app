import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';

sealed class TransactionFormState extends Equatable {
  const TransactionFormState();

  @override
  List<Object?> get props => [];
}

final class TransactionFormLoading extends TransactionFormState {
  const TransactionFormLoading();
}

final class TransactionFormLoadError extends TransactionFormState {
  const TransactionFormLoadError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// The sheet has what it needs: live accounts to pick from and categories
/// ordered recents-first within their kind.
final class TransactionFormReady extends TransactionFormState {
  const TransactionFormReady({
    required this.accounts,
    required this.categories,
    required this.recentCategoryIds,
    this.submitting = false,
    this.error,
  });

  final List<AccountWithBalance> accounts;
  final List<Category> categories;
  final List<UuidValue> recentCategoryIds;
  final bool submitting;

  /// Validation/server failure shown inline in the sheet.
  final Failure? error;

  /// Categories of [kind], most recently used first, then manual order.
  List<Category> categoriesFor(CategoryKind kind) {
    final ofKind = [
      for (final c in categories)
        if (c.kind == kind) c,
    ];
    final recentRank = {
      for (final (i, id) in recentCategoryIds.indexed) id: i,
    };
    ofKind.sort((a, b) {
      final ra = recentRank[a.id] ?? recentCategoryIds.length;
      final rb = recentRank[b.id] ?? recentCategoryIds.length;
      if (ra != rb) return ra.compareTo(rb);
      return a.sortOrder.compareTo(b.sortOrder);
    });
    return ofKind;
  }

  TransactionFormReady copyWith({
    bool? submitting,
    Failure? error,
    bool clearError = false,
  }) => TransactionFormReady(
    accounts: accounts,
    categories: categories,
    recentCategoryIds: recentCategoryIds,
    submitting: submitting ?? this.submitting,
    error: clearError ? null : (error ?? this.error),
  );

  @override
  List<Object?> get props => [
    accounts,
    categories,
    recentCategoryIds,
    submitting,
    error,
  ];
}

final class TransactionFormSaved extends TransactionFormState {
  const TransactionFormSaved(this.transaction);

  final MoneyTransaction transaction;

  @override
  List<Object?> get props => [transaction];
}

final class TransactionFormDeleted extends TransactionFormState {
  const TransactionFormDeleted();
}
