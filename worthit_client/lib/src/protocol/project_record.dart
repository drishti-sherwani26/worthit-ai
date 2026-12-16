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

abstract class ProjectRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectRecord._({
    this.id,
    required this.workspaceId,
    required this.clientId,
    required this.name,
    this.description,
    required this.contractValueMinor,
    required this.estimatedCostMinor,
    required this.hourlyRateMinor,
    required this.estimatedHours,
    required this.startDate,
    required this.deadline,
    required this.status,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProjectRecord({
    int? id,
    required int workspaceId,
    required int clientId,
    required String name,
    String? description,
    required int contractValueMinor,
    required int estimatedCostMinor,
    required int hourlyRateMinor,
    required double estimatedHours,
    required DateTime startDate,
    required DateTime deadline,
    required String status,
    required String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectRecordImpl;

  factory ProjectRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectRecord(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      clientId: jsonSerialization['clientId'] as int,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      contractValueMinor: jsonSerialization['contractValueMinor'] as int,
      estimatedCostMinor: jsonSerialization['estimatedCostMinor'] as int,
      hourlyRateMinor: jsonSerialization['hourlyRateMinor'] as int,
      estimatedHours: (jsonSerialization['estimatedHours'] as num).toDouble(),
      startDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      deadline: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadline'],
      ),
      status: jsonSerialization['status'] as String,
      currency: jsonSerialization['currency'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int workspaceId;

  int clientId;

  String name;

  String? description;

  int contractValueMinor;

  int estimatedCostMinor;

  int hourlyRateMinor;

  double estimatedHours;

  DateTime startDate;

  DateTime deadline;

  String status;

  String currency;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ProjectRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectRecord copyWith({
    int? id,
    int? workspaceId,
    int? clientId,
    String? name,
    String? description,
    int? contractValueMinor,
    int? estimatedCostMinor,
    int? hourlyRateMinor,
    double? estimatedHours,
    DateTime? startDate,
    DateTime? deadline,
    String? status,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'clientId': clientId,
      'name': name,
      if (description != null) 'description': description,
      'contractValueMinor': contractValueMinor,
      'estimatedCostMinor': estimatedCostMinor,
      'hourlyRateMinor': hourlyRateMinor,
      'estimatedHours': estimatedHours,
      'startDate': startDate.toJson(),
      'deadline': deadline.toJson(),
      'status': status,
      'currency': currency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'clientId': clientId,
      'name': name,
      if (description != null) 'description': description,
      'contractValueMinor': contractValueMinor,
      'estimatedCostMinor': estimatedCostMinor,
      'hourlyRateMinor': hourlyRateMinor,
      'estimatedHours': estimatedHours,
      'startDate': startDate.toJson(),
      'deadline': deadline.toJson(),
      'status': status,
      'currency': currency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectRecordImpl extends ProjectRecord {
  _ProjectRecordImpl({
    int? id,
    required int workspaceId,
    required int clientId,
    required String name,
    String? description,
    required int contractValueMinor,
    required int estimatedCostMinor,
    required int hourlyRateMinor,
    required double estimatedHours,
    required DateTime startDate,
    required DateTime deadline,
    required String status,
    required String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         clientId: clientId,
         name: name,
         description: description,
         contractValueMinor: contractValueMinor,
         estimatedCostMinor: estimatedCostMinor,
         hourlyRateMinor: hourlyRateMinor,
         estimatedHours: estimatedHours,
         startDate: startDate,
         deadline: deadline,
         status: status,
         currency: currency,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectRecord copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    int? clientId,
    String? name,
    Object? description = _Undefined,
    int? contractValueMinor,
    int? estimatedCostMinor,
    int? hourlyRateMinor,
    double? estimatedHours,
    DateTime? startDate,
    DateTime? deadline,
    String? status,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectRecord(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      clientId: clientId ?? this.clientId,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      contractValueMinor: contractValueMinor ?? this.contractValueMinor,
      estimatedCostMinor: estimatedCostMinor ?? this.estimatedCostMinor,
      hourlyRateMinor: hourlyRateMinor ?? this.hourlyRateMinor,
      estimatedHours: estimatedHours ?? this.estimatedHours,
      startDate: startDate ?? this.startDate,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
