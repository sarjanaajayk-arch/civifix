# CivicFix Backend Architecture

CivicFix is an AI-assisted, location-aware, multi-city civic complaint reporting and resolution platform. The initial demo city is **Hyderabad, India** (`HYD`), while every entity is scoped by `cityId` to support multiple cities without redesign.

> **Disclaimer**: Hyderabad departments, wards, and default SLA rows created by `SeedService` are **demo configuration records only**. CivicFix does **not** claim official GHMC API access or official municipal SLA targets.

## High-Level Architecture

```mermaid
flowchart TD
    F["Flutter App (civicfix_flutter)"] -->|"Generated typed Serverpod client"| S["Serverpod 4.2.0 Backend (civicfix_server)"]
    S --> DB[("PostgreSQL 16")]
    S --> Auth["Serverpod Auth IDP + JWT + RBAC"]
    S --> Core["Domain Services (Complaint, Priority, Assignment, Duplicate, SLA, Audit)"]
    S --> Storage["Serverpod Private Cloud Storage"]
    S --> Outbox["Transactional Outbox (n8n_outbox_event)"]
    Outbox -->|"HMAC-SHA256 signed POST"| N8N["n8n Workflow Orchestrator"]
    N8N --> Gemini["Gemini AI Analysis"]
    N8N --> Auto["Notifications / Reminders / Escalations"]
    Gemini --> N8N
    N8N -->|"HMAC-SHA256 signed callback"| CB["Serverpod Relic Web Routes (/api/integrations/n8n/*)"]
    CB --> Core
    Core --> DB
```

## Responsibility Separation

- **Serverpod (source of truth)**:
  - Authentication (Serverpod `serverpod_auth_idp_server` 4.2.0 + JWT refresh)
  - Server-side RBAC (`citizen`, `officer`, `departmentAdmin`, `superAdmin`)
  - Input, coordinate, transition, and jurisdiction validation
  - PostgreSQL persistence and transactional multi-record updates
  - Safety-first deterministic priority calculation
  - Jurisdiction- and workload-aware officer assignment
  - Duplicate grouping preserving every citizen's tracking code
  - Private attachment upload descriptions, verification, and signed downloads
  - Audit trail, status history, assignment history, and in-app notifications
  - Outbox event persistence and HMAC-authenticated webhook callbacks
- **n8n (orchestration)**:
  - Receives `complaint.created` and other lifecycle events from Serverpod
  - Invokes Gemini using credentials stored inside n8n
  - Coordinates duplicate checks, notifications, reminders, and SLA escalations
  - Calls back into Serverpod's authenticated web routes instead of writing directly to PostgreSQL

## Database Entities

All models are defined as `.spy.yaml` files under `civicfix_server/lib/src/`:

- **Preserved existing models**: `City` (`city`), `Department` (`department`), `Ward` (`ward` — extended non-destructively with nullable `centerLatitude`, `centerLongitude`, `boundaryGeoJson`).
- **Identity & jurisdiction**: `UserProfile` (`user_profile`), `Officer` (`officer`), `OfficerWardCoverage` (`officer_ward_coverage`).
- **Complaints & lifecycle**: `Complaint` (`complaint`), `ComplaintAttachment` (`complaint_attachment`), `ComplaintStatusHistory` (`complaint_status_history`), `AssignmentHistory` (`assignment_history`), `CitizenFeedback` (`citizen_feedback`).
- **Duplicate grouping**: `DuplicateGroup` (`duplicate_group`), `DuplicateReportLink` (`duplicate_report_link`).
- **Operations & governance**: `SlaPolicy` (`sla_policy`), `AppNotification` (`app_notification`), `AuditLog` (`audit_log`).
- **n8n reliability**: `N8nOutboxEvent` (`n8n_outbox_event`), `ProcessedIntegrationEvent` (`processed_integration_event`).

## Authentication & RBAC

Identity is always derived from `session.authenticated?.authUserId`. Client payloads cannot choose `role` or `departmentId`.

| Role | Capabilities |
| --- | --- |
| `citizen` | Complete/update own profile (always starts `citizen`), submit complaints, view own complaints/history, upload private evidence, view public nearby map summaries (no PII), submit feedback after resolution, read own notifications |
| `officer` | View assigned complaints and personal workload, update assigned complaints (`accepted` / `inProgress` / `resolved`), upload verified resolution evidence |
| `departmentAdmin` | View/manage complaints, officers, SLA alerts/policies, duplicate linking, scheduling, reassignment, manual severity override, and audit logs scoped to their own city + department |
| `superAdmin` | Cross-city platform dashboard, manage cities/departments/wards/officers/roles/SLA policies, override assignments with mandatory reason, inspect audit logs, retry failed n8n outbox events, run SLA monitor |

## Complaint Lifecycle

Valid transitions enforced server-side in `ValidationService`:

- `submitted` → `accepted`, `reassigned`, `rejected`
- `accepted` → `scheduled`, `inProgress`, `reassigned`, `rejected`
- `scheduled` → `inProgress`, `reassigned`, `rejected`
- `reassigned` → `accepted`, `scheduled`, `inProgress`, `reassigned`, `rejected`
- `inProgress` → `resolved`, `reassigned`, `rejected`
- `resolved` / `rejected` → terminal states

Rejection and reassignment require a meaningful `reason` (≥ 5 characters). Resolution requires `resolutionNotes` (≥ 5 characters) or verified resolution evidence (`purpose = 'resolution'`, `isVerified = true`).

## Priority Calculation (Safety-First)

Implemented in `PriorityService`:

$$\text{priorityScore} = \text{severityBase} + \text{independentReportPoints} + \text{publicImpactPoints} + \text{waitingTimePoints}$$

- `severityBase`: `critical = 1000`, `high = 700`, `moderate = 400`, `low = 100`
- `independentReportPoints`: `10 × (distinctReporters - 1)`, capped at `100`
- `publicImpactPoints`: clamped `0..100`
- `waitingTimePoints`: `floor(elapsedHours / 2)`, capped at `50`

Because the maximum supporting sum is `250 < 300` (tier gap), **no volume of lower-severity reports can ever outrank a higher safety severity**. AI suggestions can escalate a severity when confident, never auto-downgrade a `high`/`critical` citizen safety report.

## Officer Assignment Logic

Implemented in `AssignmentService`:

1. Match `cityId`, `departmentId`, and `OfficerWardCoverage` for `wardId`.
2. Exclude inactive, unavailable, or full officers (`activeCount >= maxActiveComplaints`).
3. Pick lowest `activeCount / maxActiveComplaints` ratio.
4. Deterministic tie-break: oldest `lastAssignedAt` (never-assigned first), then lowest `officer.id`.
5. If no eligible officer exists: leave unassigned, notify department admins, emit `complaint.escalated`, and audit `assignment.no_eligible_officer`.
6. Manual overrides require a reason and write `AssignmentHistory` + `AuditLog`.
