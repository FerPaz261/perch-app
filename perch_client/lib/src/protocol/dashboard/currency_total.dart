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

/// Sum of account balances sharing one currency. Not persisted.
abstract class CurrencyTotal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CurrencyTotal._({
    required this.currency,
    required this.totalMinor,
  });

  factory CurrencyTotal({
    required String currency,
    required int totalMinor,
  }) = _CurrencyTotalImpl;

  factory CurrencyTotal.fromJson(Map<String, dynamic> jsonSerialization) {
    return CurrencyTotal(
      currency: jsonSerialization['currency'] as String,
      totalMinor: jsonSerialization['totalMinor'] as int,
    );
  }

  String currency;

  int totalMinor;

  /// Returns a shallow copy of this [CurrencyTotal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CurrencyTotal copyWith({
    String? currency,
    int? totalMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CurrencyTotal',
      'currency': currency,
      'totalMinor': totalMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CurrencyTotal',
      'currency': currency,
      'totalMinor': totalMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CurrencyTotalImpl extends CurrencyTotal {
  _CurrencyTotalImpl({
    required String currency,
    required int totalMinor,
  }) : super._(
         currency: currency,
         totalMinor: totalMinor,
       );

  /// Returns a shallow copy of this [CurrencyTotal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CurrencyTotal copyWith({
    String? currency,
    int? totalMinor,
  }) {
    return CurrencyTotal(
      currency: currency ?? this.currency,
      totalMinor: totalMinor ?? this.totalMinor,
    );
  }
}
