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
import '../../domain/transaction_repository.dart';
import 'transaction_form_state.dart';

/// Backs the add/edit entry sheet: loads the pickable accounts and
/// categories, then submits or deletes one entry.
class TransactionFormCubit extends Cubit<TransactionFormState> {
  TransactionFormCubit(
    this._transactions,
    this._accounts,
    this._categories, {
    this.keepCategoryId,
  }) : super(const TransactionFormLoading());

  final TransactionRepository _transactions;
  final AccountRepository _accounts;
  final CategoryRepository _categories;

  /// The edited entry's category: stays pickable even once archived, so
  /// editing an old entry never silently drops its label.
  final UuidValue? keepCategoryId;

  Future<void> load() async {
    emit(const TransactionFormLoading());
    try {
      final results = await Future.wait<Object>([
        _accounts.listWithBalances(includeArchived: false),
        _categories.list(includeArchived: true),
        _transactions.recentCategoryIds(limit: 8),
      ]);
      emit(
        TransactionFormReady(
          accounts: results[0] as List<AccountWithBalance>,
          categories: [
            for (final c in results[1] as List<Category>)
              if (!c.archived || c.id == keepCategoryId) c,
          ],
          recentCategoryIds: results[2] as List<UuidValue>,
        ),
      );
    } on Failure catch (f) {
      emit(TransactionFormLoadError(f.message));
    }
  }

  /// Adds a category just created from the sheet's "New category" chip.
  void addCategory(Category category) {
    final s = state;
    if (s is! TransactionFormReady) return;
    emit(
      TransactionFormReady(
        accounts: s.accounts,
        categories: [...s.categories, category],
        recentCategoryIds: [category.id!, ...s.recentCategoryIds],
        submitting: s.submitting,
        errorMessage: s.errorMessage,
      ),
    );
  }

  /// Creates when [id] is null, updates otherwise.
  Future<void> submit({
    UuidValue? id,
    required UuidValue accountId,
    required TransactionType type,
    required int amountMinor,
    required DateTime date,
    UuidValue? categoryId,
    UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
  }) async {
    final s = state;
    if (s is! TransactionFormReady || s.submitting) return;
    emit(s.copyWith(submitting: true, clearError: true));
    try {
      final saved = id == null
          ? await _transactions.createTransaction(
              accountId: accountId,
              type: type,
              amountMinor: amountMinor,
              date: date,
              categoryId: categoryId,
              counterAccountId: counterAccountId,
              counterAmountMinor: counterAmountMinor,
              note: note,
            )
          : await _transactions.updateTransaction(
              id: id,
              accountId: accountId,
              type: type,
              amountMinor: amountMinor,
              date: date,
              categoryId: categoryId,
              counterAccountId: counterAccountId,
              counterAmountMinor: counterAmountMinor,
              note: note,
            );
      emit(TransactionFormSaved(saved));
    } on Failure catch (f) {
      emit(s.copyWith(submitting: false, errorMessage: f.message));
    }
  }

  Future<void> delete(UuidValue id) async {
    final s = state;
    if (s is! TransactionFormReady || s.submitting) return;
    emit(s.copyWith(submitting: true, clearError: true));
    try {
      await _transactions.deleteTransaction(id);
      emit(const TransactionFormDeleted());
    } on Failure catch (f) {
      emit(s.copyWith(submitting: false, errorMessage: f.message));
    }
  }
}
