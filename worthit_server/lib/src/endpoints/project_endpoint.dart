import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Project endpoint for managing projects.
class ProjectEndpoint extends Endpoint {
  /// Creates a new project in a workspace.
  Future<ProjectRecord> createProject(
    Session session,
    int workspaceId,
    int clientId,
    String name,
    String description,
    int contractValueMinor,
    int estimatedCostMinor,
    int hourlyRateMinor,
    double estimatedHours,
    DateTime startDate,
    DateTime deadline,
    String status,
    String currency,
  ) async {
    final project = ProjectRecord(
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
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await ProjectRecord.db.insertRow(session, project);
    return project;
  }

  /// Lists all projects in a workspace.
  Future<List<ProjectRecord>> listProjects(
    Session session,
    int workspaceId, {
    int? limit,
    int? offset,
  }) async {
    return await ProjectRecord.db.find(
      session,
      where: (t) => t.workspaceId.equals(workspaceId),
      orderBy: (t) => t.createdAt,
      limit: limit,
      offset: offset,
    );
  }

  /// Retrieves a project by ID.
  Future<ProjectRecord?> getProject(Session session, int projectId) async {
    return await ProjectRecord.db.findById(session, projectId);
  }

  /// Updates a project.
  Future<ProjectRecord?> updateProject(
    Session session,
    int projectId,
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
  ) async {
    final project = await ProjectRecord.db.findById(session, projectId);
    if (project == null) return null;

    final updated = project.copyWith(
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
      updatedAt: DateTime.now(),
    );

    return await ProjectRecord.db.updateRow(session, updated);
  }

  /// Archives a project.
  Future<ProjectRecord?> archiveProject(Session session, int projectId) async {
    final project = await ProjectRecord.db.findById(session, projectId);
    if (project == null) return null;

    final updated = project.copyWith(
      status: 'Archived',
      updatedAt: DateTime.now(),
    );

    return await ProjectRecord.db.updateRow(session, updated);
  }

  /// Restores an archived project.
  Future<ProjectRecord?> restoreProject(Session session, int projectId) async {
    final project = await ProjectRecord.db.findById(session, projectId);
    if (project == null) return null;

    final updated = project.copyWith(
      status: 'Draft',
      updatedAt: DateTime.now(),
    );

    return await ProjectRecord.db.updateRow(session, updated);
  }
}
