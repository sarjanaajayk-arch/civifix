import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard_service.dart';

class NotificationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<AppNotification>> getMyNotifications(
    Session session, {
    bool unreadOnly = false,
    int limit = 50,
    int offset = 0,
  }) async {
    final authId = AuthGuardService.requireAuthUserIdentifier(session);
    return AppNotification.db.find(
      session,
      where: (t) {
        final mine = t.recipientUserIdentifier.equals(authId);
        return unreadOnly ? (mine & t.isRead.equals(false)) : mine;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 200),
      offset: offset < 0 ? 0 : offset,
    );
  }

  Future<AppNotification> markNotificationAsRead(
    Session session,
    int notificationId,
  ) async {
    final authId = AuthGuardService.requireAuthUserIdentifier(session);
    final notification = await AppNotification.db.findById(
      session,
      notificationId,
    );
    if (notification == null) {
      throw CivicException(
        code: 'not_found',
        message: 'Notification not found.',
      );
    }
    if (notification.recipientUserIdentifier != authId) {
      throw CivicException(
        code: 'forbidden',
        message: 'You cannot modify another user\'s notification.',
      );
    }
    if (notification.isRead) return notification;
    return AppNotification.db.updateRow(
      session,
      notification.copyWith(isRead: true),
    );
  }

  Future<int> markAllNotificationsAsRead(Session session) async {
    final authId = AuthGuardService.requireAuthUserIdentifier(session);
    final unread = await AppNotification.db.find(
      session,
      where: (t) =>
          t.recipientUserIdentifier.equals(authId) & t.isRead.equals(false),
      limit: 500,
    );
    for (final n in unread) {
      await AppNotification.db.updateRow(session, n.copyWith(isRead: true));
    }
    return unread.length;
  }
}
