import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'outbox_service.dart';

class NotificationService {
  NotificationService._();

  static Future<AppNotification> create(
    Session session, {
    required String recipientUserIdentifier,
    int? complaintId,
    required String notificationType,
    required String title,
    required String message,
    bool emitOutboxEvent = true,
    Transaction? transaction,
  }) async {
    final now = DateTime.now().toUtc();
    final notification = await AppNotification.db.insertRow(
      session,
      AppNotification(
        recipientUserIdentifier: recipientUserIdentifier,
        complaintId: complaintId,
        notificationType: notificationType,
        title: title,
        message: message,
        isRead: false,
        createdAt: now,
      ),
      transaction: transaction,
    );

    if (emitOutboxEvent) {
      await OutboxService.enqueue(
        session,
        eventType: OutboxService.citizenNotificationRequested,
        aggregateType: 'notification',
        aggregateId: notification.id.toString(),
        data: <String, dynamic>{
          'notificationId': notification.id,
          'complaintId': complaintId,
          'notificationType': notificationType,
          'title': title,
          'message': message,
        },
        transaction: transaction,
      );
    }
    return notification;
  }

  static Future<void> notifyDepartmentAdmins(
    Session session, {
    required int cityId,
    required int? departmentId,
    int? complaintId,
    required String notificationType,
    required String title,
    required String message,
    Transaction? transaction,
  }) async {
    final admins = await UserProfile.db.find(
      session,
      where: (t) {
        final base =
            t.role.equals(CivicRole.departmentAdmin) &
            t.cityId.equals(cityId) &
            t.isActive.equals(true);
        if (departmentId != null) {
          return base & t.departmentId.equals(departmentId);
        }
        return base;
      },
      transaction: transaction,
    );

    for (final admin in admins) {
      await create(
        session,
        recipientUserIdentifier: admin.authUserIdentifier,
        complaintId: complaintId,
        notificationType: notificationType,
        title: title,
        message: message,
        emitOutboxEvent: false,
        transaction: transaction,
      );
    }
  }
}
