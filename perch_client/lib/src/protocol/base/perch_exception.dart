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

/// Serializable exception for user-facing validation/business errors.
/// Unlike plain Dart exceptions (generic 500 on the client), the message
/// survives the wire so the app can show it. Never put sensitive data here.
abstract class PerchException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  PerchException._({required this.message});

  factory PerchException({required String message}) = _PerchExceptionImpl;

  factory PerchException.fromJson(Map<String, dynamic> jsonSerialization) {
    return PerchException(message: jsonSerialization['message'] as String);
  }

  String message;

  /// Returns a shallow copy of this [PerchException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PerchException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PerchException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PerchException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'PerchException(message: $message)';
  }
}

class _PerchExceptionImpl extends PerchException {
  _PerchExceptionImpl({required String message}) : super._(message: message);

  /// Returns a shallow copy of this [PerchException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PerchException copyWith({String? message}) {
    return PerchException(message: message ?? this.message);
  }
}
