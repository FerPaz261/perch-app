import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/errors/failures.dart';
import '../../../accounts/domain/account_repository.dart';
import '../../../categories/domain/category_repository.dart';
import '../../domain/recurring_repository.dart';

sealed class RuleFormState extends Equatable {
  const RuleFormState();

  @override
  List<Object?> get props => [];
}

final class RuleFormLoading extends RuleFormState {
  const RuleFormLoading();
}

final class RuleFormLoadError extends RuleFormState {
  const RuleFormLoadError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class RuleFormReady extends RuleFormState {
  const RuleFormReady({
    required this.accounts,
    required this.categories,
    this.submitting = false,
    this.errorMessage,
  });

  final List<AccountWithBalance> accounts;
  final List<Category> categories;
  final bool submitting;
  final String? errorMessage;

  List<Category> categoriesFor(CategoryKind kind) => [
    for (final c in categories)
      if (c.kind == kind) c,
  ];

  RuleFormReady copyWith({
    bool? submitting,
    String? errorMessage,
    bool clearError = false,
  }) => RuleFormReady(
    accounts: accounts,
    categories: categories,
    submitting: submitting ?? this.submitting,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [accounts, categories, submitting, errorMessage];
}

final class RuleFormSaved extends RuleFormState {
  const RuleFormSaved();
}

final class RuleFormDeleted extends RuleFormState {
  const RuleFormDeleted();
}

/// Backs the recurring-rule form: loads pickable accounts/categories, then
/// submits or deletes one rule.
class RuleFormCubit extends Cubit<RuleFormState> {
  RuleFormCubit(this._recurring, this._accounts, this._categories)
    : super(const RuleFormLoading());

  final RecurringRepository _recurring;
  final AccountRepository _accounts;
  final CategoryRepository _categories;

  Future<void> load() async {
    emit(const RuleFormLoading());
    try {
      final results = await Future.wait<Object>([
        _accounts.listWithBalances(includeArchived: false),
        _categories.list(includeArchived: false),
      ]);
      emit(
        RuleFormReady(
          accounts: results[0] as List<AccountWithBalance>,
          categories: results[1] as List<Category>,
        ),
      );
    } on Failure catch (f) {
      emit(RuleFormLoadError(f.message));
    }
  }

  /// Creates when [id] is null, updates otherwise.
  Future<void> submit({
    UuidValue? id,
    required UuidValue accountId,
    UuidValue? categoryId,
    required TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
    bool active = true,
  }) async {
    final s = state;
    if (s is! RuleFormReady || s.submitting) return;
    emit(s.copyWith(submitting: true, clearError: true));
    try {
      if (id == null) {
        await _recurring.createRule(
          accountId: accountId,
          categoryId: categoryId,
          type: type,
          amountMinor: amountMinor,
          foreignAmountMinor: foreignAmountMinor,
          foreignCurrency: foreignCurrency,
          description: description,
          frequency: frequency,
          nextDueDate: nextDueDate,
          endDate: endDate,
          autoPost: autoPost,
        );
      } else {
        await _recurring.updateRule(
          id: id,
          accountId: accountId,
          categoryId: categoryId,
          type: type,
          amountMinor: amountMinor,
          foreignAmountMinor: foreignAmountMinor,
          foreignCurrency: foreignCurrency,
          description: description,
          frequency: frequency,
          nextDueDate: nextDueDate,
          endDate: endDate,
          autoPost: autoPost,
          active: active,
        );
      }
      emit(const RuleFormSaved());
    } on Failure catch (f) {
      emit(s.copyWith(submitting: false, errorMessage: f.message));
    }
  }

  Future<void> delete(UuidValue id) async {
    final s = state;
    if (s is! RuleFormReady || s.submitting) return;
    emit(s.copyWith(submitting: true, clearError: true));
    try {
      await _recurring.deleteRule(id);
      emit(const RuleFormDeleted());
    } on Failure catch (f) {
      emit(s.copyWith(submitting: false, errorMessage: f.message));
    }
  }
}
