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
import '../projects/project.dart' as _ivtjr8tj;

/// A project with its server-computed saved total. Not persisted.
abstract class ProjectWithProgress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectWithProgress._({
    required this.project,
    required this.savedMinor,
  });

  factory ProjectWithProgress({
    required _ivtjr8tj.Project project,
    required int savedMinor,
  }) = _ProjectWithProgressImpl;

  factory ProjectWithProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectWithProgress(
      project: _i80pax96.Protocol().deserialize<_ivtjr8tj.Project>(
        jsonSerialization['project'],
      ),
      savedMinor: jsonSerialization['savedMinor'] as int,
    );
  }

  _ivtjr8tj.Project project;

  /// SUM of its contributions, base-currency minor units.
  int savedMinor;

  /// Returns a shallow copy of this [ProjectWithProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectWithProgress copyWith({
    _ivtjr8tj.Project? project,
    int? savedMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectWithProgress',
      'project': project.toJson(),
      'savedMinor': savedMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectWithProgress',
      'project': project.toJsonForProtocol(),
      'savedMinor': savedMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProjectWithProgressImpl extends ProjectWithProgress {
  _ProjectWithProgressImpl({
    required _ivtjr8tj.Project project,
    required int savedMinor,
  }) : super._(
         project: project,
         savedMinor: savedMinor,
       );

  /// Returns a shallow copy of this [ProjectWithProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectWithProgress copyWith({
    _ivtjr8tj.Project? project,
    int? savedMinor,
  }) {
    return ProjectWithProgress(
      project: project ?? this.project.copyWith(),
      savedMinor: savedMinor ?? this.savedMinor,
    );
  }
}
