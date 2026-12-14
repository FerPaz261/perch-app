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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// One month's income and expenses in base currency. Not persisted.
abstract class CashflowPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CashflowPoint._({
    required this.year,
    required this.month,
    required this.incomeBaseMinor,
    required this.expenseBaseMinor,
  });

  factory CashflowPoint({
    required int year,
    required int month,
    required int incomeBaseMinor,
    required int expenseBaseMinor,
  }) = _CashflowPointImpl;

  factory CashflowPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return CashflowPoint(
      year: jsonSerialization['year'] as int,
      month: jsonSerialization['month'] as int,
      incomeBaseMinor: jsonSerialization['incomeBaseMinor'] as int,
      expenseBaseMinor: jsonSerialization['expenseBaseMinor'] as int,
    );
  }

  int year;

  int month;

  int incomeBaseMinor;

  int expenseBaseMinor;

  /// Returns a shallow copy of this [CashflowPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CashflowPoint copyWith({
    int? year,
    int? month,
    int? incomeBaseMinor,
    int? expenseBaseMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CashflowPoint',
      'year': year,
      'month': month,
      'incomeBaseMinor': incomeBaseMinor,
      'expenseBaseMinor': expenseBaseMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CashflowPoint',
      'year': year,
      'month': month,
      'incomeBaseMinor': incomeBaseMinor,
      'expenseBaseMinor': expenseBaseMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CashflowPointImpl extends CashflowPoint {
  _CashflowPointImpl({
    required int year,
    required int month,
    required int incomeBaseMinor,
    required int expenseBaseMinor,
  }) : super._(
         year: year,
         month: month,
         incomeBaseMinor: incomeBaseMinor,
         expenseBaseMinor: expenseBaseMinor,
       );

  /// Returns a shallow copy of this [CashflowPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CashflowPoint copyWith({
    int? year,
    int? month,
    int? incomeBaseMinor,
    int? expenseBaseMinor,
  }) {
    return CashflowPoint(
      year: year ?? this.year,
      month: month ?? this.month,
      incomeBaseMinor: incomeBaseMinor ?? this.incomeBaseMinor,
      expenseBaseMinor: expenseBaseMinor ?? this.expenseBaseMinor,
    );
  }
}
