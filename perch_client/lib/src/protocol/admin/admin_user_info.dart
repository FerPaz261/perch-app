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

/// A user as visible to the admin app: identity only. Deliberately excludes
/// everything else Perch stores (accounts, transactions, budgets, projects,
/// categories, notes) — the admin surface has no way to even query those.
abstract class AdminUserInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminUserInfo._({
    required this.id,
    required this.email,
    required this.createdAt,
    required this.blocked,
  });

  factory AdminUserInfo({
    required _isc.UuidValue id,
    required String email,
    required DateTime createdAt,
    required bool blocked,
  }) = _AdminUserInfoImpl;

  factory AdminUserInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminUserInfo(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      email: jsonSerialization['email'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      blocked: _isc.BoolJsonExtension.fromJson(jsonSerialization['blocked']),
    );
  }

  _isc.UuidValue id;

  String email;

  DateTime createdAt;

  bool blocked;

  /// Returns a shallow copy of this [AdminUserInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminUserInfo copyWith({
    _isc.UuidValue? id,
    String? email,
    DateTime? createdAt,
    bool? blocked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminUserInfo',
      'id': id.toJson(),
      'email': email,
      'createdAt': createdAt.toJson(),
      'blocked': blocked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminUserInfo',
      'id': id.toJson(),
      'email': email,
      'createdAt': createdAt.toJson(),
      'blocked': blocked,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminUserInfoImpl extends AdminUserInfo {
  _AdminUserInfoImpl({
    required _isc.UuidValue id,
    required String email,
    required DateTime createdAt,
    required bool blocked,
  }) : super._(
         id: id,
         email: email,
         createdAt: createdAt,
         blocked: blocked,
       );

  /// Returns a shallow copy of this [AdminUserInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminUserInfo copyWith({
    _isc.UuidValue? id,
    String? email,
    DateTime? createdAt,
    bool? blocked,
  }) {
    return AdminUserInfo(
      id: id ?? this.id,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      blocked: blocked ?? this.blocked,
    );
  }
}
