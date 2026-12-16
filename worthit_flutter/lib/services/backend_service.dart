import 'package:worthit_client/worthit_client.dart';
import '../client.dart';

class WorkspaceService {
  Future<Workspace> createWorkspace({
    required String name,
    required String type,
    required int ownerUserId,
    String defaultCurrency = 'INR',
  }) async {
    return await client.workspace.createWorkspace(
      name,
      type,
      ownerUserId,
      defaultCurrency,
    );
  }

  Future<List<Workspace>> listWorkspaces(int ownerUserId) async {
    return await client.workspace.listWorkspaces(ownerUserId);
  }

  Future<Workspace?> getWorkspace(int workspaceId) async {
    return await client.workspace.getWorkspace(workspaceId);
  }
}

class ClientService {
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

  Future<List<ClientRecord>> listClients(int workspaceId) async {
    return await client.client.listClients(workspaceId);
  }

  Future<ClientRecord?> getClient({
    required int clientId,
    required int workspaceId,
  }) async {
    return await client.client.getClient(clientId, workspaceId);
  }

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

  Future<ClientRecord?> archiveClient({
    required int clientId,
    required int workspaceId,
  }) async {
    return await client.client.archiveClient(clientId, workspaceId);
  }

  Future<ClientRecord?> restoreClient({
    required int clientId,
    required int workspaceId,
  }) async {
    return await client.client.restoreClient(clientId, workspaceId);
  }
}
