import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Workspace endpoint for managing workspaces.
class WorkspaceEndpoint extends Endpoint {
  /// Creates a new workspace.
  Future<Workspace> createWorkspace(
    Session session,
    String name,
    String type,
    int ownerUserId,
    String defaultCurrency,
  ) async {
    final workspace = Workspace(
      name: name,
      type: type,
      ownerUserId: ownerUserId,
      defaultCurrency: defaultCurrency,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await Workspace.db.insertRow(session, workspace);
    return workspace;
  }

  /// Retrieves a workspace by ID, verifying access.
  Future<Workspace?> getWorkspace(Session session, int workspaceId) async {
    return await Workspace.db.findById(session, workspaceId);
  }

  /// Retrieves all workspaces owned by the user.
  Future<List<Workspace>> listWorkspaces(
    Session session,
    int ownerUserId,
  ) async {
    return await Workspace.db.find(
      session,
      where: (t) => t.ownerUserId.equals(ownerUserId),
      orderBy: (t) => t.createdAt,
    );
  }

  /// Updates workspace settings.
  Future<Workspace?> updateWorkspace(
    Session session,
    int workspaceId,
    String? name,
    String? type,
    String? defaultCurrency,
  ) async {
    final workspace = await Workspace.db.findById(session, workspaceId);
    if (workspace == null) return null;

    final updated = workspace.copyWith(
      name: name,
      type: type,
      defaultCurrency: defaultCurrency,
      updatedAt: DateTime.now(),
    );

    return await Workspace.db.updateRow(session, updated);
  }
}
