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
import '../../domain/recurring_repository.dart';

sealed class RulesState extends Equatable {
  const RulesState();

  @override
  List<Object?> get props => [];
}

final class RulesLoading extends RulesState {
  const RulesLoading();
}

final class RulesError extends RulesState {
  const RulesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class RulesLoaded extends RulesState {
  RulesLoaded(this.rules, List<AccountWithBalance> accounts)
    : accountsById = {for (final a in accounts) a.account.id!: a.account};

  /// Soonest due first (server order).
  final List<RecurringRule> rules;

  /// For naming the account and knowing the amount's currency.
  final Map<UuidValue, Account> accountsById;

  @override
  List<Object?> get props => [rules, accountsById];
}

/// The recurring-rules manager list.
class RulesCubit extends Cubit<RulesState> {
  RulesCubit(this._recurring, this._accounts) : super(const RulesLoading());

  final RecurringRepository _recurring;
  final AccountRepository _accounts;

  Future<void> load() async {
    emit(const RulesLoading());
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final results = await Future.wait<Object>([
        _recurring.list(),
        _accounts.listWithBalances(includeArchived: true),
      ]);
      emit(
        RulesLoaded(
          results[0] as List<RecurringRule>,
          results[1] as List<AccountWithBalance>,
        ),
      );
    } on Failure catch (f) {
      if (state is! RulesLoaded) emit(RulesError(f.message));
    }
  }
}
