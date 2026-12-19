# n8n Integration Guide

CivicFix uses **Serverpod's transactional outbox** (`n8n_outbox_event`) for outbound events and **HMAC-SHA256–authenticated Relic web routes** for inbound callbacks.

Gemini API credentials should live inside **n8n** rather than inside the Dart server.

## Environment Configuration

Configure these variables on the Serverpod process (see `.env.example`):

- `N8N_ENABLED=true`
- `N8N_WEBHOOK_URL=http://localhost:5678/webhook/civicfix-events` (use `/webhook-test/...` while testing in n8n UI)
- `N8N_WEBHOOK_SECRET=<shared outbound secret>`
- `N8N_CALLBACK_SECRET=<shared callback secret>`
- `N8N_TIMEOUT_SECONDS=10`
- `N8N_CALLBACK_TOLERANCE_SECONDS=300`
- `AI_LOW_CONFIDENCE_THRESHOLD=0.65`

## Outbound Events (Serverpod → n8n)

Supported `eventType` values:

1. `complaint.created`
2. `complaint.analysis.requested`
3. `complaint.analysis.completed`
4. `complaint.assignment.requested`
5. `complaint.assignment.completed`
6. `complaint.status.changed`
7. `complaint.sla.warning`
8. `complaint.sla.breached`
9. `complaint.escalated`
10. `citizen.notification.requested`

### Outbound Headers

- `Content-Type: application/json; charset=utf-8`
- `X-CivicFix-Timestamp: <unix-epoch-seconds>`
- `X-CivicFix-Event-Id: <uuid>`
- `X-CivicFix-Event-Type: <eventType>`
- `X-CivicFix-Signature: sha256=<hex>`

Signature formula:

```text
HMAC-SHA256(secret, "<timestamp>.<eventId>.<rawBody>")
```

### Envelope Format

```json
{
  "schemaVersion": 1,
  "eventId": "550e8400-e29b-41d4-a716-446655440000",
  "eventType": "complaint.created",
  "occurredAt": "2026-12-19T12:00:00.000Z",
  "source": "civicfix-server",
  "data": {
    "complaintId": 12,
    "trackingCode": "CF-HYD-2026-A1B2C3D4",
    "cityId": 1,
    "departmentId": null,
    "wardId": 1,
    "title": "Deep pothole near junction",
    "description": "Large damaged section blocking traffic lane",
    "issueCategory": "pothole",
    "latitude": 17.4312,
    "longitude": 78.4071,
    "address": "Road No. 36, Jubilee Hills, Hyderabad",
    "reportedSeverity": "high",
    "verifiedSeverity": null,
    "status": "submitted",
    "priorityScore": 700,
    "assignedOfficerId": null,
    "attachmentReferences": []
  }
}
```

PII (reporter email, phone, auth ID) is intentionally omitted.

### Reliability & Retries

- Events are written inside the complaint transaction.
- If n8n is offline, complaint submission still succeeds.
- `OutboxDispatchFutureCall` polls pending/due events every 1 minute (and monitors SLA every 5 minutes).
- Failed deliveries use exponential backoff (30s, 60s, 120s, 240s, … up to 3600s, `maxAttempts = 5`).
- Super admins can reset/retry failed events via `client.admin.retryFailedAutomationEvents(...)`.

## Inbound Callbacks (n8n → Serverpod)

Served on the Serverpod **web server** (default `http://localhost:8082`):

- `GET /api/integrations/health` — safe readiness check (no secrets returned)
- `POST /api/integrations/n8n/complaint-analysis` — persists validated AI analysis, recalculates priority, links same-city duplicates, runs safe officer assignment
- `POST /api/integrations/n8n/automation-result` — records workflow completion/error audit entry

### Required Callback Headers

- `X-CivicFix-Timestamp: <unix-epoch-seconds or ISO-8601 UTC>`
- `X-CivicFix-Event-Id: <unique idempotency key>`
- `X-CivicFix-Signature: sha256=<HMAC-SHA256(N8N_CALLBACK_SECRET, "$timestamp.$eventId.$rawBody")>`

### Example `complaint-analysis` Request Body

```json
{
  "complaintId": 12,
  "detectedCategory": "open_manhole",
  "suggestedDepartmentCode": "DRAIN",
  "suggestedSeverity": "critical",
  "confidence": 0.91,
  "summary": "Open drainage manhole posing severe public safety risk.",
  "tags": ["drainage", "safety-critical"],
  "duplicateCandidateIds": [],
  "suggestedAction": "Dispatch emergency crew and barricade site immediately.",
  "modelMetadata": "gemini-2.5-flash via n8n",
  "autoAssign": true
}
```

### Example Response (`200 OK`)

```json
{
  "status": "processed",
  "eventId": "n8n-analysis-12-001",
  "complaintId": 12,
  "trackingCode": "CF-HYD-2026-A1B2C3D4",
  "departmentId": 4,
  "assignedOfficerId": 2,
  "priorityScore": 1000,
  "needsManualReview": false,
  "warnings": []
}
```

Serverpod validates:
- Signature (constant-time comparison) & timestamp tolerance (`401` on failure)
- Idempotency by `eventId` via `processed_integration_event` (returns `duplicate: true` safely on replay)
- Department existence and same-city membership (invalid suggestions ignored + flagged `needsManualReview`)
- Officer existence, active/available status, department, and ward coverage (invalid suggestions ignored)
- Never allows AI to auto-downgrade a `high` or `critical` citizen safety report

## Example n8n Gemini Workflow

1. **Webhook Trigger**: `POST /webhook/civicfix-events`
2. **Verify Signature (Code node)**: Verify `X-CivicFix-Signature` against `$env.N8N_WEBHOOK_SECRET`.
3. **Switch on `eventType`**:
   - `complaint.created` → **Gemini node** (classify category, departmentCode `ROADS|WATER|SAN|DRAIN|LIGHT`, severity `low|moderate|high|critical`, confidence `0..1`, summary, tags, suggestedAction) → **Code node** to compute HMAC signature with `N8N_CALLBACK_SECRET` → **HTTP Request** `POST http://localhost:8082/api/integrations/n8n/complaint-analysis`.
   - `complaint.sla.warning` / `complaint.sla.breached` / `complaint.escalated` / `citizen.notification.requested` → send email/WhatsApp/Slack/SMS once providers are configured, then report result to `POST http://localhost:8082/api/integrations/n8n/automation-result`.

## Testing the Callback Locally

Compute the HMAC signature for a raw JSON body and send a `POST` request to `http://localhost:8082/api/integrations/n8n/complaint-analysis` with `X-CivicFix-Timestamp`, `X-CivicFix-Event-Id`, and `X-CivicFix-Signature`. You can verify readiness first with `GET http://localhost:8082/api/integrations/health`.
