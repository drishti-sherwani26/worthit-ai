import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Client endpoint for managing clients.
class ClientEndpoint extends Endpoint {
  /// Creates a new client in a workspace.
  Future<ClientRecord> createClient(
    Session session,
    int workspaceId,
    String name,
    String contactPerson,
    String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
  ) async {
    final client = ClientRecord(
      workspaceId: workspaceId,
      name: name,
      contactPerson: contactPerson,
      email: email,
      phone: phone,
      industry: industry,
      website: website,
      notes: notes,
      status: 'Active',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    await ClientRecord.db.insertRow(session, client);
    return client;
  }

  /// Lists all clients in a workspace.
  Future<List<ClientRecord>> listClients(
    Session session,
    int workspaceId, {
    int? limit,
    int? offset,
  }) async {
    return await ClientRecord.db.find(
      session,
      where: (t) => t.workspaceId.equals(workspaceId),
      orderBy: (t) => t.createdAt,
      limit: limit,
      offset: offset,
    );
  }

  /// Retrieves a client by ID, verifying workspace ownership.
  Future<ClientRecord?> getClient(
    Session session,
    int clientId,
    int workspaceId,
  ) async {
    final client = await ClientRecord.db.findById(session, clientId);
    if (client == null || client.workspaceId != workspaceId) return null;
    return client;
  }

  /// Updates a client, verifying workspace ownership.
  Future<ClientRecord?> updateClient(
    Session session,
    int clientId,
    int workspaceId, {
    String? name,
    String? contactPerson,
    String? email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    String? status,
  }) async {
    final client = await ClientRecord.db.findById(session, clientId);
    if (client == null || client.workspaceId != workspaceId) return null;
    
    final updated = client.copyWith(
      name: name,
      contactPerson: contactPerson,
      email: email,
      phone: phone,
      industry: industry,
      website: website,
      notes: notes,
      status: status,
      updatedAt: DateTime.now(),
    );
    
    return await ClientRecord.db.updateRow(session, updated);
  }

  /// Archives a client (sets status to Archived), verifying workspace ownership.
  Future<ClientRecord?> archiveClient(
    Session session,
    int clientId,
    int workspaceId,
  ) async {
    final client = await ClientRecord.db.findById(session, clientId);
    if (client == null || client.workspaceId != workspaceId) return null;
    
    final updated = client.copyWith(
      status: 'Archived',
      updatedAt: DateTime.now(),
    );
    
    return await ClientRecord.db.updateRow(session, updated);
  }

  /// Restores an archived client (sets status to Active), verifying workspace ownership.
  Future<ClientRecord?> restoreClient(
    Session session,
    int clientId,
    int workspaceId,
  ) async {
    final client = await ClientRecord.db.findById(session, clientId);
    if (client == null || client.workspaceId != workspaceId) return null;
    
    final updated = client.copyWith(
      status: 'Active',
      updatedAt: DateTime.now(),
    );
    
    return await ClientRecord.db.updateRow(session, updated);
  }
}
