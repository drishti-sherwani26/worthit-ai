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

abstract class ActivityLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActivityLog._({
    this.id,
    required this.workspaceId,
    required this.actorUserId,
    required this.eventType,
    this.entityReference,
    required this.createdAt,
  });

  factory ActivityLog({
    int? id,
    required int workspaceId,
    required int actorUserId,
    required String eventType,
    String? entityReference,
    required DateTime createdAt,
  }) = _ActivityLogImpl;

  factory ActivityLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActivityLog(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int,
      eventType: jsonSerialization['eventType'] as String,
      entityReference: jsonSerialization['entityReference'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int workspaceId;

  int actorUserId;

  String eventType;

  String? entityReference;

  DateTime createdAt;

  /// Returns a shallow copy of this [ActivityLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActivityLog copyWith({
    int? id,
    int? workspaceId,
    int? actorUserId,
    String? eventType,
    String? entityReference,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActivityLog',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'actorUserId': actorUserId,
      'eventType': eventType,
      if (entityReference != null) 'entityReference': entityReference,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActivityLog',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'actorUserId': actorUserId,
      'eventType': eventType,
      if (entityReference != null) 'entityReference': entityReference,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActivityLogImpl extends ActivityLog {
  _ActivityLogImpl({
    int? id,
    required int workspaceId,
    required int actorUserId,
    required String eventType,
    String? entityReference,
    required DateTime createdAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         actorUserId: actorUserId,
         eventType: eventType,
         entityReference: entityReference,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ActivityLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActivityLog copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    int? actorUserId,
    String? eventType,
    Object? entityReference = _Undefined,
    DateTime? createdAt,
  }) {
    return ActivityLog(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      actorUserId: actorUserId ?? this.actorUserId,
      eventType: eventType ?? this.eventType,
      entityReference: entityReference is String?
          ? entityReference
          : this.entityReference,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
