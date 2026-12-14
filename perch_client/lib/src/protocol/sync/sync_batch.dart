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
import '../accounts/account.dart' as _ijs1hrmc;
import '../budgets/budget.dart' as _i8w11u5v;
import '../categories/category.dart' as _igagfyw0;
import '../projects/project.dart' as _ivtjr8tj;
import '../projects/project_contribution.dart' as _io95agbr;
import '../recurring/recurring_rule.dart' as _i43bu50n;
import '../settings/exchange_rate.dart' as _ih6yoqbv;
import '../settings/user_settings.dart' as _i1q9zata;
import '../transactions/money_transaction.dart' as _ixuv7hsc;

/// One atomic batch of rows travelling between the device's SQLite store
/// and the server (adoption upload, delta push, or delta pull). Lists may be
/// empty; soft-deleted rows travel too — they are the tombstones. Computed
/// DTOs (balances, summaries) never sync: both sides recompute from rows.
abstract class SyncBatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SyncBatch._({
    required this.settings,
    required this.exchangeRates,
    required this.accounts,
    required this.categories,
    required this.projects,
    required this.budgets,
    required this.recurringRules,
    required this.transactions,
    required this.contributions,
  });

  factory SyncBatch({
    required List<_i1q9zata.UserSettings> settings,
    required List<_ih6yoqbv.ExchangeRate> exchangeRates,
    required List<_ijs1hrmc.Account> accounts,
    required List<_igagfyw0.Category> categories,
    required List<_ivtjr8tj.Project> projects,
    required List<_i8w11u5v.Budget> budgets,
    required List<_i43bu50n.RecurringRule> recurringRules,
    required List<_ixuv7hsc.MoneyTransaction> transactions,
    required List<_io95agbr.ProjectContribution> contributions,
  }) = _SyncBatchImpl;

  factory SyncBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncBatch(
      settings: _i80pax96.Protocol().deserialize<List<_i1q9zata.UserSettings>>(
        jsonSerialization['settings'],
      ),
      exchangeRates: _i80pax96.Protocol()
          .deserialize<List<_ih6yoqbv.ExchangeRate>>(
            jsonSerialization['exchangeRates'],
          ),
      accounts: _i80pax96.Protocol().deserialize<List<_ijs1hrmc.Account>>(
        jsonSerialization['accounts'],
      ),
      categories: _i80pax96.Protocol().deserialize<List<_igagfyw0.Category>>(
        jsonSerialization['categories'],
      ),
      projects: _i80pax96.Protocol().deserialize<List<_ivtjr8tj.Project>>(
        jsonSerialization['projects'],
      ),
      budgets: _i80pax96.Protocol().deserialize<List<_i8w11u5v.Budget>>(
        jsonSerialization['budgets'],
      ),
      recurringRules: _i80pax96.Protocol()
          .deserialize<List<_i43bu50n.RecurringRule>>(
            jsonSerialization['recurringRules'],
          ),
      transactions: _i80pax96.Protocol()
          .deserialize<List<_ixuv7hsc.MoneyTransaction>>(
            jsonSerialization['transactions'],
          ),
      contributions: _i80pax96.Protocol()
          .deserialize<List<_io95agbr.ProjectContribution>>(
            jsonSerialization['contributions'],
          ),
    );
  }

  List<_i1q9zata.UserSettings> settings;

  List<_ih6yoqbv.ExchangeRate> exchangeRates;

  List<_ijs1hrmc.Account> accounts;

  List<_igagfyw0.Category> categories;

  List<_ivtjr8tj.Project> projects;

  List<_i8w11u5v.Budget> budgets;

  List<_i43bu50n.RecurringRule> recurringRules;

  List<_ixuv7hsc.MoneyTransaction> transactions;

  List<_io95agbr.ProjectContribution> contributions;

  /// Returns a shallow copy of this [SyncBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SyncBatch copyWith({
    List<_i1q9zata.UserSettings>? settings,
    List<_ih6yoqbv.ExchangeRate>? exchangeRates,
    List<_ijs1hrmc.Account>? accounts,
    List<_igagfyw0.Category>? categories,
    List<_ivtjr8tj.Project>? projects,
    List<_i8w11u5v.Budget>? budgets,
    List<_i43bu50n.RecurringRule>? recurringRules,
    List<_ixuv7hsc.MoneyTransaction>? transactions,
    List<_io95agbr.ProjectContribution>? contributions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SyncBatch',
      'settings': settings.toJson(valueToJson: (v) => v.toJson()),
      'exchangeRates': exchangeRates.toJson(valueToJson: (v) => v.toJson()),
      'accounts': accounts.toJson(valueToJson: (v) => v.toJson()),
      'categories': categories.toJson(valueToJson: (v) => v.toJson()),
      'projects': projects.toJson(valueToJson: (v) => v.toJson()),
      'budgets': budgets.toJson(valueToJson: (v) => v.toJson()),
      'recurringRules': recurringRules.toJson(valueToJson: (v) => v.toJson()),
      'transactions': transactions.toJson(valueToJson: (v) => v.toJson()),
      'contributions': contributions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SyncBatch',
      'settings': settings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'exchangeRates': exchangeRates.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'accounts': accounts.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'categories': categories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'projects': projects.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'budgets': budgets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recurringRules': recurringRules.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'transactions': transactions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'contributions': contributions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SyncBatchImpl extends SyncBatch {
  _SyncBatchImpl({
    required List<_i1q9zata.UserSettings> settings,
    required List<_ih6yoqbv.ExchangeRate> exchangeRates,
    required List<_ijs1hrmc.Account> accounts,
    required List<_igagfyw0.Category> categories,
    required List<_ivtjr8tj.Project> projects,
    required List<_i8w11u5v.Budget> budgets,
    required List<_i43bu50n.RecurringRule> recurringRules,
    required List<_ixuv7hsc.MoneyTransaction> transactions,
    required List<_io95agbr.ProjectContribution> contributions,
  }) : super._(
         settings: settings,
         exchangeRates: exchangeRates,
         accounts: accounts,
         categories: categories,
         projects: projects,
         budgets: budgets,
         recurringRules: recurringRules,
         transactions: transactions,
         contributions: contributions,
       );

  /// Returns a shallow copy of this [SyncBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SyncBatch copyWith({
    List<_i1q9zata.UserSettings>? settings,
    List<_ih6yoqbv.ExchangeRate>? exchangeRates,
    List<_ijs1hrmc.Account>? accounts,
    List<_igagfyw0.Category>? categories,
    List<_ivtjr8tj.Project>? projects,
    List<_i8w11u5v.Budget>? budgets,
    List<_i43bu50n.RecurringRule>? recurringRules,
    List<_ixuv7hsc.MoneyTransaction>? transactions,
    List<_io95agbr.ProjectContribution>? contributions,
  }) {
    return SyncBatch(
      settings: settings ?? this.settings.map((e0) => e0.copyWith()).toList(),
      exchangeRates:
          exchangeRates ??
          this.exchangeRates.map((e0) => e0.copyWith()).toList(),
      accounts: accounts ?? this.accounts.map((e0) => e0.copyWith()).toList(),
      categories:
          categories ?? this.categories.map((e0) => e0.copyWith()).toList(),
      projects: projects ?? this.projects.map((e0) => e0.copyWith()).toList(),
      budgets: budgets ?? this.budgets.map((e0) => e0.copyWith()).toList(),
      recurringRules:
          recurringRules ??
          this.recurringRules.map((e0) => e0.copyWith()).toList(),
      transactions:
          transactions ?? this.transactions.map((e0) => e0.copyWith()).toList(),
      contributions:
          contributions ??
          this.contributions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
