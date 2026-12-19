import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class AuditService {
  AuditService._();

  static Future<AuditLog> record(
    Session session, {
    required String actorUserIdentifier,
    required String action,
    required String entityType,
    required String entityId,
    int? cityId,
    int? departmentId,
    Map<String, dynamic>? details,
    String? reason,
    Transaction? transaction,
  }) async {
    return AuditLog.db.insertRow(
      session,
      AuditLog(
        actorUserIdentifier: actorUserIdentifier,
        action: action,
        entityType: entityType,
        entityId: entityId,
        cityId: cityId,
        departmentId: departmentId,
        detailsJson: details == null ? null : jsonEncode(details),
        reason: reason?.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
  }
}
