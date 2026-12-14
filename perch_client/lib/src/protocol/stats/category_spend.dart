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

/// One category's spending for a month, base currency. Not persisted.
abstract class CategorySpend
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategorySpend._({
    required this.category,
    required this.spentBaseMinor,
  });

  factory CategorySpend({
    required _igagfyw0.Category category,
    required int spentBaseMinor,
  }) = _CategorySpendImpl;

  factory CategorySpend.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategorySpend(
      category: _i80pax96.Protocol().deserialize<_igagfyw0.Category>(
        jsonSerialization['category'],
      ),
      spentBaseMinor: jsonSerialization['spentBaseMinor'] as int,
    );
  }

  _igagfyw0.Category category;

  int spentBaseMinor;

  /// Returns a shallow copy of this [CategorySpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategorySpend copyWith({
    _igagfyw0.Category? category,
    int? spentBaseMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategorySpend',
      'category': category.toJson(),
      'spentBaseMinor': spentBaseMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategorySpend',
      'category': category.toJsonForProtocol(),
      'spentBaseMinor': spentBaseMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategorySpendImpl extends CategorySpend {
  _CategorySpendImpl({
    required _igagfyw0.Category category,
    required int spentBaseMinor,
  }) : super._(
         category: category,
         spentBaseMinor: spentBaseMinor,
       );

  /// Returns a shallow copy of this [CategorySpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategorySpend copyWith({
    _igagfyw0.Category? category,
    int? spentBaseMinor,
  }) {
    return CategorySpend(
      category: category ?? this.category.copyWith(),
      spentBaseMinor: spentBaseMinor ?? this.spentBaseMinor,
    );
  }
}
