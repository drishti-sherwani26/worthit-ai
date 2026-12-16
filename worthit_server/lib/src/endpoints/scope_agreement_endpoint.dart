import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// ScopeAgreement endpoint for managing project scope agreements.
class ScopeAgreementEndpoint extends Endpoint {
  /// Creates a new scope agreement for a project.
  Future<ScopeAgreement> createScopeAgreement(
    Session session,
    int workspaceId,
    int projectId,
    String objectives,
    String deliverables,
    String includedFeatures,
    String excludedFeatures,
    int includedRevisions,
    String paymentTerms,
    int budgetMinor,
    DateTime deadline,
    int additionalRateMinor,
    String notes,
  ) async {
    final project = await ProjectRecord.db.findById(session, projectId);
    if (project == null) throw ArgumentError('Project not found');
    if (project.workspaceId != workspaceId) {
      throw ArgumentError('Project does not belong to this workspace');
    }

    final agreement = ScopeAgreement(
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
      isLocked: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await ScopeAgreement.db.insertRow(session, agreement);
    return agreement;
  }

  /// Retrieves a scope agreement for a project, verifying workspace ownership.
  Future<ScopeAgreement?> getScopeAgreement(
    Session session,
    int projectId,
    int workspaceId,
  ) async {
    return await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) => t.projectId.equals(projectId).and(t.workspaceId.equals(workspaceId)),
    );
  }

  /// Updates a scope agreement, verifying workspace ownership.
  Future<ScopeAgreement?> updateScopeAgreement(
    Session session,
    int projectId,
    int workspaceId, {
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
  ) async {
    final agreement = await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) => t.projectId.equals(projectId).and(t.workspaceId.equals(workspaceId)),
    );
    if (agreement == null) return null;

    final updated = agreement.copyWith(
      deliverables: deliverables ?? agreement.deliverables,
      includedFeatures: includedFeatures ?? agreement.includedFeatures,
      excludedFeatures: excludedFeatures ?? agreement.excludedFeatures,
      includedRevisions: includedRevisions ?? agreement.includedRevisions,
      paymentTerms: paymentTerms ?? agreement.paymentTerms,
      budgetMinor: budgetMinor ?? agreement.budgetMinor,
      deadline: deadline ?? agreement.deadline,
      additionalRateMinor: additionalRateMinor ?? agreement.additionalRateMinor,
      notes: notes ?? agreement.notes,
      updatedAt: DateTime.now(),
    );

    return await ScopeAgreement.db.updateRow(session, updated);
  }

  /// Locks the scope agreement (baseline confirmation).
  Future<ScopeAgreement?> lockScopeAgreement(
    Session session,
    int projectId,
    int workspaceId,
  ) async {
    final agreement = await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) => t.projectId.equals(projectId).and(t.workspaceId.equals(workspaceId)),
    );
    if (agreement == null) return null;

    if (agreement.isLocked) return agreement;

    final updated = agreement.copyWith(
      isLocked: true,
      updatedAt: DateTime.now(),
    );

    return await ScopeAgreement.db.updateRow(session, updated);
  }
}