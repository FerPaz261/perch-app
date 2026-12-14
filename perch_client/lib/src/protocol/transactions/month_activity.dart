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
import '../transactions/money_transaction.dart' as _ixuv7hsc;

/// One month of transactions plus its totals — the Activity screen's unit of
/// thought, mirroring the old one-sheet-per-month Excel workbook. Not
/// persisted.
abstract class MonthActivity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MonthActivity._({
    required this.year,
    required this.month,
    required this.incomeBaseMinor,
    required this.expenseBaseMinor,
    required this.transactions,
  });

  factory MonthActivity({
    required int year,
    required int month,
    required int incomeBaseMinor,
    required int expenseBaseMinor,
    required List<_ixuv7hsc.MoneyTransaction> transactions,
  }) = _MonthActivityImpl;

  factory MonthActivity.fromJson(Map<String, dynamic> jsonSerialization) {
    return MonthActivity(
      year: jsonSerialization['year'] as int,
      month: jsonSerialization['month'] as int,
      incomeBaseMinor: jsonSerialization['incomeBaseMinor'] as int,
      expenseBaseMinor: jsonSerialization['expenseBaseMinor'] as int,
      transactions: _i80pax96.Protocol()
          .deserialize<List<_ixuv7hsc.MoneyTransaction>>(
            jsonSerialization['transactions'],
          ),
    );
  }

  int year;

  int month;

  /// Month totals converted to base-currency minor units (transfers excluded).
  int incomeBaseMinor;

  int expenseBaseMinor;

  /// Ordered by date descending.
  List<_ixuv7hsc.MoneyTransaction> transactions;

  /// Returns a shallow copy of this [MonthActivity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MonthActivity copyWith({
    int? year,
    int? month,
    int? incomeBaseMinor,
    int? expenseBaseMinor,
    List<_ixuv7hsc.MoneyTransaction>? transactions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MonthActivity',
      'year': year,
      'month': month,
      'incomeBaseMinor': incomeBaseMinor,
      'expenseBaseMinor': expenseBaseMinor,
      'transactions': transactions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MonthActivity',
      'year': year,
      'month': month,
      'incomeBaseMinor': incomeBaseMinor,
      'expenseBaseMinor': expenseBaseMinor,
      'transactions': transactions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MonthActivityImpl extends MonthActivity {
  _MonthActivityImpl({
    required int year,
    required int month,
    required int incomeBaseMinor,
    required int expenseBaseMinor,
    required List<_ixuv7hsc.MoneyTransaction> transactions,
  }) : super._(
         year: year,
         month: month,
         incomeBaseMinor: incomeBaseMinor,
         expenseBaseMinor: expenseBaseMinor,
         transactions: transactions,
       );

  /// Returns a shallow copy of this [MonthActivity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MonthActivity copyWith({
    int? year,
    int? month,
    int? incomeBaseMinor,
    int? expenseBaseMinor,
    List<_ixuv7hsc.MoneyTransaction>? transactions,
  }) {
    return MonthActivity(
      year: year ?? this.year,
      month: month ?? this.month,
      incomeBaseMinor: incomeBaseMinor ?? this.incomeBaseMinor,
      expenseBaseMinor: expenseBaseMinor ?? this.expenseBaseMinor,
      transactions:
          transactions ?? this.transactions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
