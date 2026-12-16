import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

class ScopeAgreementEndpoint extends Endpoint {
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
    final project = await ProjectRecord.db.findById(
      session,
      projectId,
    );

    if (project == null) {
      throw ArgumentError('Project not found');
    }

    if (project.workspaceId != workspaceId) {
      throw ArgumentError(
        'Project does not belong to this workspace',
      );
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

    return await ScopeAgreement.db.insertRow(
      session,
      agreement,
    );
  }

  Future<ScopeAgreement?> getScopeAgreement(
    Session session,
    int projectId,
    int workspaceId,
  ) async {
    return await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) =>
          t.projectId.equals(projectId) &
          t.workspaceId.equals(workspaceId),
    );
  }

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
  }) async {
    final agreement = await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) =>
          t.projectId.equals(projectId) &
          t.workspaceId.equals(workspaceId),
    );

    if (agreement == null) return null;

    if (agreement.isLocked) {
      throw StateError('Confirmed agreement cannot be edited');
    }

    final updated = agreement.copyWith(
      objectives: objectives ?? agreement.objectives,
      deliverables: deliverables ?? agreement.deliverables,
      includedFeatures:
          includedFeatures ?? agreement.includedFeatures,
      excludedFeatures:
          excludedFeatures ?? agreement.excludedFeatures,
      includedRevisions:
          includedRevisions ?? agreement.includedRevisions,
      paymentTerms: paymentTerms ?? agreement.paymentTerms,
      budgetMinor: budgetMinor ?? agreement.budgetMinor,
      deadline: deadline ?? agreement.deadline,
      additionalRateMinor:
          additionalRateMinor ?? agreement.additionalRateMinor,
      notes: notes ?? agreement.notes,
      updatedAt: DateTime.now(),
    );

    return await ScopeAgreement.db.updateRow(
      session,
      updated,
    );
  }

  Future<ScopeAgreement?> lockScopeAgreement(
    Session session,
    int projectId,
    int workspaceId,
  ) async {
    final agreement = await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) =>
          t.projectId.equals(projectId) &
          t.workspaceId.equals(workspaceId),
    );

    if (agreement == null) return null;
    if (agreement.isLocked) return agreement;

    final updated = agreement.copyWith(
      isLocked: true,
      updatedAt: DateTime.now(),
    );

    return await ScopeAgreement.db.updateRow(
      session,
      updated,
    );
  }
}