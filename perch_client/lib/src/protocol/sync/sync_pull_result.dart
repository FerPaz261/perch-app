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
import '../sync/sync_batch.dart' as _izffi9n6;

/// Delta pull response. [serverNow] is the server-authoritative cursor for
/// the NEXT pull — never the device clock; the client pulls with a small
/// overlap and dedupes by id, so rows committed by in-flight transactions
/// are not skipped.
abstract class SyncPullResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SyncPullResult._({
    required this.batch,
    required this.serverNow,
  });

  factory SyncPullResult({
    required _izffi9n6.SyncBatch batch,
    required DateTime serverNow,
  }) = _SyncPullResultImpl;

  factory SyncPullResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncPullResult(
      batch: _i80pax96.Protocol().deserialize<_izffi9n6.SyncBatch>(
        jsonSerialization['batch'],
      ),
      serverNow: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverNow'],
      ),
    );
  }

  _izffi9n6.SyncBatch batch;

  DateTime serverNow;

  /// Returns a shallow copy of this [SyncPullResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SyncPullResult copyWith({
    _izffi9n6.SyncBatch? batch,
    DateTime? serverNow,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SyncPullResult',
      'batch': batch.toJson(),
      'serverNow': serverNow.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SyncPullResult',
      'batch': batch.toJsonForProtocol(),
      'serverNow': serverNow.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SyncPullResultImpl extends SyncPullResult {
  _SyncPullResultImpl({
    required _izffi9n6.SyncBatch batch,
    required DateTime serverNow,
  }) : super._(
         batch: batch,
         serverNow: serverNow,
       );

  /// Returns a shallow copy of this [SyncPullResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SyncPullResult copyWith({
    _izffi9n6.SyncBatch? batch,
    DateTime? serverNow,
  }) {
    return SyncPullResult(
      batch: batch ?? this.batch.copyWith(),
      serverNow: serverNow ?? this.serverNow,
    );
  }
}
