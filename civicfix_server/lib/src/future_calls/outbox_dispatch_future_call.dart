import 'package:serverpod/serverpod.dart';

import '../services/outbox_service.dart';
import '../services/sla_service.dart';

/// Background Serverpod FutureCall for reliable n8n outbox dispatch and SLA monitoring.
class OutboxDispatchFutureCall extends FutureCall {
  Future<void> dispatchPendingEvents(Session session) async {
    await OutboxService.dispatchPending(session, limit: 25);
  }

  Future<void> monitorSla(Session session) async {
    await SlaService.runMonitor(
      session,
      actorUserIdentifier: 'system:sla-monitor',
    );
    await OutboxService.dispatchPending(session, limit: 25);
  }
}
