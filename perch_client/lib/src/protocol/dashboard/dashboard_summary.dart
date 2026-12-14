/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:perch_client/src/protocol/protocol.dart' as _i80pax96;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../dashboard/account_with_balance.dart' as _iyhbg332;
import '../dashboard/budget_status.dart' as _i1bqnw6h;
import '../dashboard/currency_total.dart' as _i9e9vn1q;
import '../recurring/recurring_rule.dart' as _i43bu50n;
import '../transactions/money_transaction.dart' as _ixuv7hsc;

/// Everything the Home screen needs in one call. Not persisted.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.netWorthBaseMinor,
    required this.currencyTotals,
    required this.accounts,
    required this.monthIncomeBaseMinor,
    required this.monthExpenseBaseMinor,
    required this.budgets,
    required this.dueRecurring,
    required this.recentTransactions,
  });

  factory DashboardSummary({
    required int netWorthBaseMinor,
    required List<_i9e9vn1q.CurrencyTotal> currencyTotals,
    required List<_iyhbg332.AccountWithBalance> accounts,
    required int monthIncomeBaseMinor,
    required int monthExpenseBaseMinor,
    required List<_i1bqnw6h.BudgetStatus> budgets,
    required List<_i43bu50n.RecurringRule> dueRecurring,
    required List<_ixuv7hsc.MoneyTransaction> recentTransactions,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      netWorthBaseMinor: jsonSerialization['netWorthBaseMinor'] as int,
      currencyTotals: _i80pax96.Protocol()
          .deserialize<List<_i9e9vn1q.CurrencyTotal>>(
            jsonSerialization['currencyTotals'],
          ),
      accounts: _i80pax96.Protocol()
          .deserialize<List<_iyhbg332.AccountWithBalance>>(
            jsonSerialization['accounts'],
          ),
      monthIncomeBaseMinor: jsonSerialization['monthIncomeBaseMinor'] as int,
      monthExpenseBaseMinor: jsonSerialization['monthExpenseBaseMinor'] as int,
      budgets: _i80pax96.Protocol().deserialize<List<_i1bqnw6h.BudgetStatus>>(
        jsonSerialization['budgets'],
      ),
      dueRecurring: _i80pax96.Protocol()
          .deserialize<List<_i43bu50n.RecurringRule>>(
            jsonSerialization['dueRecurring'],
          ),
      recentTransactions: _i80pax96.Protocol()
          .deserialize<List<_ixuv7hsc.MoneyTransaction>>(
            jsonSerialization['recentTransactions'],
          ),
    );
  }

  /// Sum of all account balances converted to base currency, minor units.
  int netWorthBaseMinor;

  /// Per-currency raw totals (unconverted), for the breakdown line.
  List<_i9e9vn1q.CurrencyTotal> currencyTotals;

  List<_iyhbg332.AccountWithBalance> accounts;

  int monthIncomeBaseMinor;

  int monthExpenseBaseMinor;

  /// Budget snapshot, most relevant first.
  List<_i1bqnw6h.BudgetStatus> budgets;

  /// Recurring rules due for one-tap confirmation.
  List<_i43bu50n.RecurringRule> dueRecurring;

  List<_ixuv7hsc.MoneyTransaction> recentTransactions;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? netWorthBaseMinor,
    List<_i9e9vn1q.CurrencyTotal>? currencyTotals,
    List<_iyhbg332.AccountWithBalance>? accounts,
    int? monthIncomeBaseMinor,
    int? monthExpenseBaseMinor,
    List<_i1bqnw6h.BudgetStatus>? budgets,
    List<_i43bu50n.RecurringRule>? dueRecurring,
    List<_ixuv7hsc.MoneyTransaction>? recentTransactions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'netWorthBaseMinor': netWorthBaseMinor,
      'currencyTotals': currencyTotals.toJson(valueToJson: (v) => v.toJson()),
      'accounts': accounts.toJson(valueToJson: (v) => v.toJson()),
      'monthIncomeBaseMinor': monthIncomeBaseMinor,
      'monthExpenseBaseMinor': monthExpenseBaseMinor,
      'budgets': budgets.toJson(valueToJson: (v) => v.toJson()),
      'dueRecurring': dueRecurring.toJson(valueToJson: (v) => v.toJson()),
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'netWorthBaseMinor': netWorthBaseMinor,
      'currencyTotals': currencyTotals.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'accounts': accounts.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'monthIncomeBaseMinor': monthIncomeBaseMinor,
      'monthExpenseBaseMinor': monthExpenseBaseMinor,
      'budgets': budgets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'dueRecurring': dueRecurring.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int netWorthBaseMinor,
    required List<_i9e9vn1q.CurrencyTotal> currencyTotals,
    required List<_iyhbg332.AccountWithBalance> accounts,
    required int monthIncomeBaseMinor,
    required int monthExpenseBaseMinor,
    required List<_i1bqnw6h.BudgetStatus> budgets,
    required List<_i43bu50n.RecurringRule> dueRecurring,
    required List<_ixuv7hsc.MoneyTransaction> recentTransactions,
  }) : super._(
         netWorthBaseMinor: netWorthBaseMinor,
         currencyTotals: currencyTotals,
         accounts: accounts,
         monthIncomeBaseMinor: monthIncomeBaseMinor,
         monthExpenseBaseMinor: monthExpenseBaseMinor,
         budgets: budgets,
         dueRecurring: dueRecurring,
         recentTransactions: recentTransactions,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? netWorthBaseMinor,
    List<_i9e9vn1q.CurrencyTotal>? currencyTotals,
    List<_iyhbg332.AccountWithBalance>? accounts,
    int? monthIncomeBaseMinor,
    int? monthExpenseBaseMinor,
    List<_i1bqnw6h.BudgetStatus>? budgets,
    List<_i43bu50n.RecurringRule>? dueRecurring,
    List<_ixuv7hsc.MoneyTransaction>? recentTransactions,
  }) {
    return DashboardSummary(
      netWorthBaseMinor: netWorthBaseMinor ?? this.netWorthBaseMinor,
      currencyTotals:
          currencyTotals ??
          this.currencyTotals.map((e0) => e0.copyWith()).toList(),
      accounts: accounts ?? this.accounts.map((e0) => e0.copyWith()).toList(),
      monthIncomeBaseMinor: monthIncomeBaseMinor ?? this.monthIncomeBaseMinor,
      monthExpenseBaseMinor:
          monthExpenseBaseMinor ?? this.monthExpenseBaseMinor,
      budgets: budgets ?? this.budgets.map((e0) => e0.copyWith()).toList(),
      dueRecurring:
          dueRecurring ?? this.dueRecurring.map((e0) => e0.copyWith()).toList(),
      recentTransactions:
          recentTransactions ??
          this.recentTransactions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
