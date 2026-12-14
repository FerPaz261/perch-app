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

/// Delta push acknowledgement. [applied] counts rows accepted (inserted or
/// last-writer-wins updated); [serverNow] stamps when the push landed.
abstract class SyncPushResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SyncPushResult._({
    required this.applied,
    required this.serverNow,
  });

  factory SyncPushResult({
    required int applied,
    required DateTime serverNow,
  }) = _SyncPushResultImpl;

  factory SyncPushResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncPushResult(
      applied: jsonSerialization['applied'] as int,
      serverNow: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverNow'],
      ),
    );
  }

  int applied;

  DateTime serverNow;

  /// Returns a shallow copy of this [SyncPushResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SyncPushResult copyWith({
    int? applied,
    DateTime? serverNow,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SyncPushResult',
      'applied': applied,
      'serverNow': serverNow.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SyncPushResult',
      'applied': applied,
      'serverNow': serverNow.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SyncPushResultImpl extends SyncPushResult {
  _SyncPushResultImpl({
    required int applied,
    required DateTime serverNow,
  }) : super._(
         applied: applied,
         serverNow: serverNow,
       );

  /// Returns a shallow copy of this [SyncPushResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SyncPushResult copyWith({
    int? applied,
    DateTime? serverNow,
  }) {
    return SyncPushResult(
      applied: applied ?? this.applied,
      serverNow: serverNow ?? this.serverNow,
    );
  }
}
