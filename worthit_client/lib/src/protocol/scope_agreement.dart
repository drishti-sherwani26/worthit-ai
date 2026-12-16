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

abstract class ScopeAgreement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScopeAgreement._({
    this.id,
    required this.workspaceId,
    required this.projectId,
    required this.objectives,
    required this.deliverables,
    required this.includedFeatures,
    required this.excludedFeatures,
    required this.includedRevisions,
    required this.paymentTerms,
    required this.budgetMinor,
    required this.deadline,
    required this.additionalRateMinor,
    this.notes,
    required this.isLocked,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScopeAgreement({
    int? id,
    required int workspaceId,
    required int projectId,
    required String objectives,
    required String deliverables,
    required String includedFeatures,
    required String excludedFeatures,
    required int includedRevisions,
    required String paymentTerms,
    required int budgetMinor,
    required DateTime deadline,
    required int additionalRateMinor,
    String? notes,
    required bool isLocked,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ScopeAgreementImpl;

  factory ScopeAgreement.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScopeAgreement(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      projectId: jsonSerialization['projectId'] as int,
      objectives: jsonSerialization['objectives'] as String,
      deliverables: jsonSerialization['deliverables'] as String,
      includedFeatures: jsonSerialization['includedFeatures'] as String,
      excludedFeatures: jsonSerialization['excludedFeatures'] as String,
      includedRevisions: jsonSerialization['includedRevisions'] as int,
      paymentTerms: jsonSerialization['paymentTerms'] as String,
      budgetMinor: jsonSerialization['budgetMinor'] as int,
      deadline: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadline'],
      ),
      additionalRateMinor: jsonSerialization['additionalRateMinor'] as int,
      notes: jsonSerialization['notes'] as String?,
      isLocked: _isc.BoolJsonExtension.fromJson(jsonSerialization['isLocked']),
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

  int projectId;

  String objectives;

  String deliverables;

  String includedFeatures;

  String excludedFeatures;

  int includedRevisions;

  String paymentTerms;

  int budgetMinor;

  DateTime deadline;

  int additionalRateMinor;

  String? notes;

  bool isLocked;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ScopeAgreement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScopeAgreement copyWith({
    int? id,
    int? workspaceId,
    int? projectId,
    String? objectives,
    String? deliverables,
    String? includedFeatures,
    String? excludedFeatures,
    int? includedRevisions,
    String? paymentTerms,
    int? budgetMinor,
    DateTime? deadline,
    int? additionalRateMinor,
    String? notes,
    bool? isLocked,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScopeAgreement',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'projectId': projectId,
      'objectives': objectives,
      'deliverables': deliverables,
      'includedFeatures': includedFeatures,
      'excludedFeatures': excludedFeatures,
      'includedRevisions': includedRevisions,
      'paymentTerms': paymentTerms,
      'budgetMinor': budgetMinor,
      'deadline': deadline.toJson(),
      'additionalRateMinor': additionalRateMinor,
      if (notes != null) 'notes': notes,
      'isLocked': isLocked,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScopeAgreement',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'projectId': projectId,
      'objectives': objectives,
      'deliverables': deliverables,
      'includedFeatures': includedFeatures,
      'excludedFeatures': excludedFeatures,
      'includedRevisions': includedRevisions,
      'paymentTerms': paymentTerms,
      'budgetMinor': budgetMinor,
      'deadline': deadline.toJson(),
      'additionalRateMinor': additionalRateMinor,
      if (notes != null) 'notes': notes,
      'isLocked': isLocked,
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

class _ScopeAgreementImpl extends ScopeAgreement {
  _ScopeAgreementImpl({
    int? id,
    required int workspaceId,
    required int projectId,
    required String objectives,
    required String deliverables,
    required String includedFeatures,
    required String excludedFeatures,
    required int includedRevisions,
    required String paymentTerms,
    required int budgetMinor,
    required DateTime deadline,
    required int additionalRateMinor,
    String? notes,
    required bool isLocked,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         projectId: projectId,
         objectives: objectives,
         deliverables: deliverables,
         includedFeatures: includedFeatures,
         excludedFeatures: excludedFeatures,
         includedRevisions: includedRevisions,
         paymentTerms: paymentTerms,
         budgetMinor: budgetMinor,
         deadline: deadline,
         additionalRateMinor: additionalRateMinor,
         notes: notes,
         isLocked: isLocked,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ScopeAgreement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScopeAgreement copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    int? projectId,
    String? objectives,
    String? deliverables,
    String? includedFeatures,
    String? excludedFeatures,
    int? includedRevisions,
    String? paymentTerms,
    int? budgetMinor,
    DateTime? deadline,
    int? additionalRateMinor,
    Object? notes = _Undefined,
    bool? isLocked,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ScopeAgreement(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      projectId: projectId ?? this.projectId,
      objectives: objectives ?? this.objectives,
      deliverables: deliverables ?? this.deliverables,
      includedFeatures: includedFeatures ?? this.includedFeatures,
      excludedFeatures: excludedFeatures ?? this.excludedFeatures,
      includedRevisions: includedRevisions ?? this.includedRevisions,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      budgetMinor: budgetMinor ?? this.budgetMinor,
      deadline: deadline ?? this.deadline,
      additionalRateMinor: additionalRateMinor ?? this.additionalRateMinor,
      notes: notes is String? ? notes : this.notes,
      isLocked: isLocked ?? this.isLocked,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
