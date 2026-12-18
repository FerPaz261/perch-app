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

/// Serializable exception for user-facing validation/business errors.
/// Unlike plain Dart exceptions (generic 500 on the client), the message
/// survives the wire so the app can show it. Never put sensitive data here.
abstract class PerchException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  PerchException._({
    required this.message,
    this.code,
    this.args,
  });

  factory PerchException({
    required String message,
    String? code,
    List<String>? args,
  }) = _PerchExceptionImpl;

  factory PerchException.fromJson(Map<String, dynamic> jsonSerialization) {
    return PerchException(
      message: jsonSerialization['message'] as String,
      code: jsonSerialization['code'] as String?,
      args: jsonSerialization['args'] == null
          ? null
          : _i80pax96.Protocol().deserialize<List<String>>(
              jsonSerialization['args'],
            ),
    );
  }

  String message;

  String? code;

  List<String>? args;

  /// Returns a shallow copy of this [PerchException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PerchException copyWith({
    String? message,
    String? code,
    List<String>? args = const _isc.$UndefinedList<String>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PerchException',
      'message': message,
      if (code != null) 'code': code,
      if (args != null) 'args': args?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PerchException',
      'message': message,
      if (code != null) 'code': code,
      if (args != null) 'args': args?.toJson(),
    };
  }

  @override
  String toString() {
    return 'PerchException(message: $message, code: $code, args: $args)';
  }
}

class _Undefined {}

class _PerchExceptionImpl extends PerchException {
  _PerchExceptionImpl({
    required String message,
    String? code,
    List<String>? args,
  }) : super._(
         message: message,
         code: code,
         args: args,
       );

  /// Returns a shallow copy of this [PerchException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PerchException copyWith({
    String? message,
    Object? code = _Undefined,
    List<String>? args = const _isc.$UndefinedList<String>(),
  }) {
    return PerchException(
      message: message ?? this.message,
      code: code is String? ? code : this.code,
      args: args is _isc.UndefinedSentinel
          ? this.args?.map((e0) => e0).toList()
          : args,
    );
  }
}
