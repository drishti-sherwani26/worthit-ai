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

abstract class ClientRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClientRecord._({
    this.id,
    required this.workspaceId,
    required this.name,
    required this.contactPerson,
    required this.email,
    this.phone,
    this.industry,
    this.website,
    this.notes,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ClientRecord({
    int? id,
    required int workspaceId,
    required String name,
    required String contactPerson,
    required String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ClientRecordImpl;

  factory ClientRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClientRecord(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      name: jsonSerialization['name'] as String,
      contactPerson: jsonSerialization['contactPerson'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      industry: jsonSerialization['industry'] as String?,
      website: jsonSerialization['website'] as String?,
      notes: jsonSerialization['notes'] as String?,
      status: jsonSerialization['status'] as String,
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

  String name;

  String contactPerson;

  String email;

  String? phone;

  String? industry;

  String? website;

  String? notes;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ClientRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClientRecord copyWith({
    int? id,
    int? workspaceId,
    String? name,
    String? contactPerson,
    String? email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClientRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'name': name,
      'contactPerson': contactPerson,
      'email': email,
      if (phone != null) 'phone': phone,
      if (industry != null) 'industry': industry,
      if (website != null) 'website': website,
      if (notes != null) 'notes': notes,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClientRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'name': name,
      'contactPerson': contactPerson,
      'email': email,
      if (phone != null) 'phone': phone,
      if (industry != null) 'industry': industry,
      if (website != null) 'website': website,
      if (notes != null) 'notes': notes,
      'status': status,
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

class _ClientRecordImpl extends ClientRecord {
  _ClientRecordImpl({
    int? id,
    required int workspaceId,
    required String name,
    required String contactPerson,
    required String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         name: name,
         contactPerson: contactPerson,
         email: email,
         phone: phone,
         industry: industry,
         website: website,
         notes: notes,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ClientRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClientRecord copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    String? name,
    String? contactPerson,
    String? email,
    Object? phone = _Undefined,
    Object? industry = _Undefined,
    Object? website = _Undefined,
    Object? notes = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClientRecord(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      contactPerson: contactPerson ?? this.contactPerson,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      industry: industry is String? ? industry : this.industry,
      website: website is String? ? website : this.website,
      notes: notes is String? ? notes : this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
