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

abstract class QuotationRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuotationRecord._({
    this.id,
    required this.projectId,
    required this.clientId,
    required this.workspaceId,
    required this.title,
    this.description,
    required this.originalContractValueMinor,
    required this.additionalWorkValueMinor,
    required this.totalValueMinor,
    required this.status,
    required this.currency,
    this.aiAnalysisResult,
    required this.createdAt,
    required this.updatedAt,
  });

  factory QuotationRecord({
    int? id,
    required int projectId,
    required int clientId,
    required int workspaceId,
    required String title,
    String? description,
    required int originalContractValueMinor,
    required int additionalWorkValueMinor,
    required int totalValueMinor,
    required String status,
    required String currency,
    String? aiAnalysisResult,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _QuotationRecordImpl;

  factory QuotationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuotationRecord(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      clientId: jsonSerialization['clientId'] as int,
      workspaceId: jsonSerialization['workspaceId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      originalContractValueMinor:
          jsonSerialization['originalContractValueMinor'] as int,
      additionalWorkValueMinor:
          jsonSerialization['additionalWorkValueMinor'] as int,
      totalValueMinor: jsonSerialization['totalValueMinor'] as int,
      status: jsonSerialization['status'] as String,
      currency: jsonSerialization['currency'] as String,
      aiAnalysisResult: jsonSerialization['aiAnalysisResult'] as String?,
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

  int projectId;

  int clientId;

  int workspaceId;

  String title;

  String? description;

  int originalContractValueMinor;

  int additionalWorkValueMinor;

  int totalValueMinor;

  String status;

  String currency;

  String? aiAnalysisResult;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuotationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuotationRecord copyWith({
    int? id,
    int? projectId,
    int? clientId,
    int? workspaceId,
    String? title,
    String? description,
    int? originalContractValueMinor,
    int? additionalWorkValueMinor,
    int? totalValueMinor,
    String? status,
    String? currency,
    String? aiAnalysisResult,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuotationRecord',
      if (id != null) 'id': id,
      'projectId': projectId,
      'clientId': clientId,
      'workspaceId': workspaceId,
      'title': title,
      if (description != null) 'description': description,
      'originalContractValueMinor': originalContractValueMinor,
      'additionalWorkValueMinor': additionalWorkValueMinor,
      'totalValueMinor': totalValueMinor,
      'status': status,
      'currency': currency,
      if (aiAnalysisResult != null) 'aiAnalysisResult': aiAnalysisResult,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuotationRecord',
      if (id != null) 'id': id,
      'projectId': projectId,
      'clientId': clientId,
      'workspaceId': workspaceId,
      'title': title,
      if (description != null) 'description': description,
      'originalContractValueMinor': originalContractValueMinor,
      'additionalWorkValueMinor': additionalWorkValueMinor,
      'totalValueMinor': totalValueMinor,
      'status': status,
      'currency': currency,
      if (aiAnalysisResult != null) 'aiAnalysisResult': aiAnalysisResult,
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

class _QuotationRecordImpl extends QuotationRecord {
  _QuotationRecordImpl({
    int? id,
    required int projectId,
    required int clientId,
    required int workspaceId,
    required String title,
    String? description,
    required int originalContractValueMinor,
    required int additionalWorkValueMinor,
    required int totalValueMinor,
    required String status,
    required String currency,
    String? aiAnalysisResult,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         projectId: projectId,
         clientId: clientId,
         workspaceId: workspaceId,
         title: title,
         description: description,
         originalContractValueMinor: originalContractValueMinor,
         additionalWorkValueMinor: additionalWorkValueMinor,
         totalValueMinor: totalValueMinor,
         status: status,
         currency: currency,
         aiAnalysisResult: aiAnalysisResult,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuotationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuotationRecord copyWith({
    Object? id = _Undefined,
    int? projectId,
    int? clientId,
    int? workspaceId,
    String? title,
    Object? description = _Undefined,
    int? originalContractValueMinor,
    int? additionalWorkValueMinor,
    int? totalValueMinor,
    String? status,
    String? currency,
    Object? aiAnalysisResult = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuotationRecord(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      clientId: clientId ?? this.clientId,
      workspaceId: workspaceId ?? this.workspaceId,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      originalContractValueMinor:
          originalContractValueMinor ?? this.originalContractValueMinor,
      additionalWorkValueMinor:
          additionalWorkValueMinor ?? this.additionalWorkValueMinor,
      totalValueMinor: totalValueMinor ?? this.totalValueMinor,
      status: status ?? this.status,
      currency: currency ?? this.currency,
      aiAnalysisResult: aiAnalysisResult is String?
          ? aiAnalysisResult
          : this.aiAnalysisResult,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
