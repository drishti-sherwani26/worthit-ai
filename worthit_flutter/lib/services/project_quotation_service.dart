import 'package:worthit_client/worthit_client.dart';
import '../client.dart';

class ProjectService {
  /// Creates a new project linked to an existing client and workspace.
  Future<ProjectRecord> createProject({
    required int workspaceId,
    required int clientId,
    required String name,
    required String description,
    required int contractValueMinor,
    required int estimatedCostMinor,
    required int hourlyRateMinor,
    required double estimatedHours,
    required DateTime startDate,
    required DateTime deadline,
    required String status,
    required String currency,
  }) async {
    return await client.project.createProject(
      workspaceId,
      clientId,
      name,
      description,
      contractValueMinor,
      estimatedCostMinor,
      hourlyRateMinor,
      estimatedHours,
      startDate,
      deadline,
      status,
      currency,
    );
  }

  /// Lists all projects for a workspace.
  Future<List<ProjectRecord>> listProjects(int workspaceId) async {
    return await client.project.listProjects(workspaceId);
  }

  /// Gets a project by ID.
  Future<ProjectRecord?> getProject(int projectId) async {
    return await client.project.getProject(projectId);
  }

  /// Updates project metadata.
  Future<ProjectRecord?> updateProject({
    required int projectId,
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
  }) async {
    return await client.project.updateProject(
      projectId,
      name,
      description,
      contractValueMinor,
      estimatedCostMinor,
      hourlyRateMinor,
      estimatedHours,
      startDate,
      deadline,
      status,
      currency,
    );
  }

  /// Archives a project.
  Future<ProjectRecord?> archiveProject(int projectId) async {
    return await client.project.archiveProject(projectId);
  }
}

class ScopeAgreementService {
  /// Creates a scope agreement for a project.
  Future<ScopeAgreement> createScopeAgreement({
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
  }) async {
    return await client.scopeAgreement.createScopeAgreement(
      workspaceId,
      projectId,
      objectives,
      deliverables,
      includedFeatures,
      excludedFeatures,
      includedRevisions,
      paymentTerms,
      budgetMinor,
      deadline,
      additionalRateMinor,
      notes ?? '',
    );
  }

  /// Gets the scope agreement for a project.
  Future<ScopeAgreement?> getScopeAgreement({
    required int workspaceId,
    required int projectId,
  }) async {
    return await client.scopeAgreement.getScopeAgreement(
      projectId,
      workspaceId,
    );
  }

  /// Updates scope agreement.
  Future<ScopeAgreement?> updateScopeAgreement({
    required int workspaceId,
    required int projectId,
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
    return await client.scopeAgreement.updateScopeAgreement(
      projectId,
      workspaceId,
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
    );
  }

  /// Locks the scope agreement baseline.
  Future<ScopeAgreement?> lockScopeAgreement({
    required int workspaceId,
    required int projectId,
  }) async {
    return await client.scopeAgreement.lockScopeAgreement(
      projectId,
      workspaceId,
    );
  }
}

class QuotationService {
  /// Creates a new quotation.
  Future<QuotationRecord> createQuotation({
    required int workspaceId,
    required int projectId,
    required int clientId,
    required String title,
    required int originalContractValueMinor,
    required int additionalWorkValueMinor,
    required int totalValueMinor,
    required String status,
    required String currency,
    String? description,
    String? aiAnalysisResult,
  }) async {
    return await client.quotation.createQuotation(
      workspaceId,
      projectId,
      clientId,
      title,
      originalContractValueMinor,
      additionalWorkValueMinor,
      totalValueMinor,
      status,
      currency,
      description,
      aiAnalysisResult,
    );
  }

  /// Lists all quotations for a workspace.
  Future<List<QuotationRecord>> listQuotations(int workspaceId) async {
    return await client.quotation.listQuotations(workspaceId);
  }

  /// Gets a quotation by ID, verifying workspace ownership.
  Future<QuotationRecord?> getQuotation({
    required int quotationId,
    required int workspaceId,
  }) async {
    return await client.quotation.getQuotation(quotationId, workspaceId);
  }

  /// Updates quotation status (approve/reject), verifying workspace ownership.
  Future<QuotationRecord?> updateQuotationStatus({
    required int quotationId,
    required String status,
    required int workspaceId,
  }) async {
    return await client.quotation.updateQuotationStatus(
      quotationId,
      status,
      workspaceId,
    );
  }

  /// Analyzes a client request against project scope using server-side AI.
  Future<Map<String, dynamic>> analyzeRequestAgainstScope({
    required int projectId,
    required String clientRequest,
  }) async {
    return await client.scopeAnalysis.analyzeRequestAgainstScope(
      projectId,
      clientRequest,
    );
  }

  /// Creates a quotation from scope analysis result.
  Future<QuotationRecord?> createQuotationFromAnalysis({
    required int projectId,
    required int clientId,
    required int workspaceId,
    required Map<String, dynamic> analysis,
    required String title,
    required int additionalWorkValueMinor,
    required String currency,
  }) async {
    return await client.scopeAnalysis.createQuotationFromAnalysis(
      projectId,
      clientId,
      workspaceId,
      analysis,
      title,
      additionalWorkValueMinor,
      currency,
    );
  }
}

/// Workspace service for workspace management operations.
class WorkspaceService {
  /// Creates a new workspace.
  Future<Workspace> createWorkspace({
    required String name,
    required String type,
    required int ownerUserId,
    required String defaultCurrency,
  }) async {
    return await client.workspace.createWorkspace(
      name,
      type,
      ownerUserId,
      defaultCurrency,
    );
  }

  /// Retrieves a workspace by ID.
  Future<Workspace?> getWorkspace(int workspaceId) async {
    return await client.workspace.getWorkspace(workspaceId);
  }

  /// Lists all workspaces owned by the user.
  Future<List<Workspace>> listWorkspaces(int ownerUserId) async {
    return await client.workspace.listWorkspaces(ownerUserId);
  }

  /// Updates workspace settings.
  Future<Workspace?> updateWorkspace({
    required int workspaceId,
    String? name,
    String? type,
    String? defaultCurrency,
  }) async {
    return await client.workspace.updateWorkspace(
      workspaceId,
      name,
      type,
      defaultCurrency,
    );
  }
}

/// Client service for client management operations.
class ClientService {
  /// Creates a new client in a workspace.
  Future<ClientRecord> createClient({
    required int workspaceId,
    required String name,
    required String contactPerson,
    required String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
  }) async {
    return await client.client.createClient(
      workspaceId,
      name,
      contactPerson,
      email,
      phone,
      industry,
      website,
      notes,
    );
  }

  /// Lists all clients in a workspace.
  Future<List<ClientRecord>> listClients(int workspaceId) async {
    return await client.client.listClients(workspaceId);
  }

  /// Retrieves a client by ID, verifying workspace ownership.
  Future<ClientRecord?> getClient({
    required int clientId,
    required int workspaceId,
  }) async {
    return await client.client.getClient(clientId, workspaceId);
  }

  /// Updates a client, verifying workspace ownership.
  Future<ClientRecord?> updateClient({
    required int clientId,
    required int workspaceId,
    String? name,
    String? contactPerson,
    String? email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    String? status,
  }) async {
    return await client.client.updateClient(
      clientId,
      workspaceId,
      name: name,
      contactPerson: contactPerson,
      email: email,
      phone: phone,
      industry: industry,
      website: website,
      notes: notes,
      status: status,
    );
  }

  /// Archives a client, verifying workspace ownership.
  Future<ClientRecord?> archiveClient({
    required int clientId,
    required int workspaceId,
  }) async {
    return await client.client.archiveClient(clientId, workspaceId);
  }

  /// Restores an archived client, verifying workspace ownership.
  Future<ClientRecord?> restoreClient({
    required int clientId,
    required int workspaceId,
  }) async {
    return await client.client.restoreClient(clientId, workspaceId);
  }
}
