import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Activity log endpoint for tracking workspace events.
class ActivityLogEndpoint extends Endpoint {
  /// Logs an activity event.
  Future<ActivityLog> logActivity(
    Session session,
    int workspaceId,
    int actorUserId,
    String eventType,
    String? entityReference,
  ) async {
    final activity = ActivityLog(
      workspaceId: workspaceId,
      actorUserId: actorUserId,
      eventType: eventType,
      entityReference: entityReference,
      createdAt: DateTime.now(),
    );
    
    await ActivityLog.db.insertRow(session, activity);
    return activity;
  }

  /// Retrieves activity logs for a workspace.
  Future<List<ActivityLog>> getActivityLogs(
    Session session,
    int workspaceId, {
    int? limit,
    int? offset,
  }) async {
    return await ActivityLog.db.find(
      session,
      where: (t) => t.workspaceId.equals(workspaceId),
      orderBy: (t) => t.createdAt,
      limit: limit,
      offset: offset,
    );
  }

  /// Retrieves recent activity logs for a workspace.
  Future<List<ActivityLog>> getRecentActivity(
    Session session,
    int workspaceId, {
    int limit = 20,
  }) async {
    return await ActivityLog.db.find(
      session,
      where: (t) => t.workspaceId.equals(workspaceId),
      orderBy: (t) => t.createdAt,
      limit: limit,
    );
  }
}
