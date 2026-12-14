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

/// What still points at a category: decides whether it can be deleted
/// outright or must be archived or merged. Not persisted.
abstract class CategoryUsage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryUsage._({
    required this.entryCount,
    required this.ruleCount,
    required this.hasBudget,
  });

  factory CategoryUsage({
    required int entryCount,
    required int ruleCount,
    required bool hasBudget,
  }) = _CategoryUsageImpl;

  factory CategoryUsage.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryUsage(
      entryCount: jsonSerialization['entryCount'] as int,
      ruleCount: jsonSerialization['ruleCount'] as int,
      hasBudget: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasBudget'],
      ),
    );
  }

  /// Live entries filed under the category.
  int entryCount;

  /// Live recurring rules that post into the category.
  int ruleCount;

  /// Whether a live budget tracks the category.
  bool hasBudget;

  /// Returns a shallow copy of this [CategoryUsage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryUsage copyWith({
    int? entryCount,
    int? ruleCount,
    bool? hasBudget,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryUsage',
      'entryCount': entryCount,
      'ruleCount': ruleCount,
      'hasBudget': hasBudget,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryUsage',
      'entryCount': entryCount,
      'ruleCount': ruleCount,
      'hasBudget': hasBudget,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryUsageImpl extends CategoryUsage {
  _CategoryUsageImpl({
    required int entryCount,
    required int ruleCount,
    required bool hasBudget,
  }) : super._(
         entryCount: entryCount,
         ruleCount: ruleCount,
         hasBudget: hasBudget,
       );

  /// Returns a shallow copy of this [CategoryUsage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryUsage copyWith({
    int? entryCount,
    int? ruleCount,
    bool? hasBudget,
  }) {
    return CategoryUsage(
      entryCount: entryCount ?? this.entryCount,
      ruleCount: ruleCount ?? this.ruleCount,
      hasBudget: hasBudget ?? this.hasBudget,
    );
  }
}
