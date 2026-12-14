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
import '../categories/category.dart' as _igagfyw0;

/// One category's budget standing for a given month. Not persisted.
abstract class BudgetStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BudgetStatus._({
    required this.category,
    this.budgetMinor,
    required this.spentMinor,
  });

  factory BudgetStatus({
    required _igagfyw0.Category category,
    int? budgetMinor,
    required int spentMinor,
  }) = _BudgetStatusImpl;

  factory BudgetStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return BudgetStatus(
      category: _i80pax96.Protocol().deserialize<_igagfyw0.Category>(
        jsonSerialization['category'],
      ),
      budgetMinor: jsonSerialization['budgetMinor'] as int?,
      spentMinor: jsonSerialization['spentMinor'] as int,
    );
  }

  _igagfyw0.Category category;

  /// The monthly limit in base-currency minor units; null when no budget set.
  int? budgetMinor;

  /// Spent in the month, converted to base-currency minor units.
  int spentMinor;

  /// Returns a shallow copy of this [BudgetStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BudgetStatus copyWith({
    _igagfyw0.Category? category,
    int? budgetMinor,
    int? spentMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BudgetStatus',
      'category': category.toJson(),
      if (budgetMinor != null) 'budgetMinor': budgetMinor,
      'spentMinor': spentMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BudgetStatus',
      'category': category.toJsonForProtocol(),
      if (budgetMinor != null) 'budgetMinor': budgetMinor,
      'spentMinor': spentMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BudgetStatusImpl extends BudgetStatus {
  _BudgetStatusImpl({
    required _igagfyw0.Category category,
    int? budgetMinor,
    required int spentMinor,
  }) : super._(
         category: category,
         budgetMinor: budgetMinor,
         spentMinor: spentMinor,
       );

  /// Returns a shallow copy of this [BudgetStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BudgetStatus copyWith({
    _igagfyw0.Category? category,
    Object? budgetMinor = _Undefined,
    int? spentMinor,
  }) {
    return BudgetStatus(
      category: category ?? this.category.copyWith(),
      budgetMinor: budgetMinor is int? ? budgetMinor : this.budgetMinor,
      spentMinor: spentMinor ?? this.spentMinor,
    );
  }
}
