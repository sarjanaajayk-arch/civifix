# CivicFix Backend API Quickstart

## Prerequisites

- Dart SDK (`^3.12.2`; tested with `3.14.3`)
- Serverpod CLI `4.2.0`
- Docker Desktop (for local PostgreSQL 16 via `docker-compose.yaml`)

## 1. Local PostgreSQL (Docker)

```powershell
cd C:\Projects\civicfix\civicfix_server
docker compose up -d
```

Development PostgreSQL listens on `localhost:8090` (`civicfix`), test PostgreSQL on `localhost:9090` (`civicfix_test`). Never run `docker compose down -v` if you want to preserve database data.

## 2. Generate Protocol & Flutter Client

```powershell
cd C:\Projects\civicfix\civicfix_server
serverpod generate
```

This updates `civicfix_server/lib/src/generated/`, `civicfix_client/`, and `civicfix_server/test/integration/test_tools/`. Never edit generated files manually.

## 3. Create & Apply Migrations

```powershell
cd C:\Projects\civicfix\civicfix_server
serverpod create-migration --tag <tag-name>
dart run bin/main.dart --apply-migrations
```

Or use the Serverpod runner (`serverpod start`), which watches for changes and applies pending migrations on startup.

## 4. Start the Backend

```powershell
cd C:\Projects\civicfix\civicfix_server
# Optional: set N8N_* environment variables in your shell first
dart run bin/main.dart --apply-migrations
```

Default ports (`config/development.yaml`):
- API Server (Flutter typed client): `http://localhost:8080`
- Insights Server: `http://localhost:8081`
- Web Server (n8n webhooks + Flutter web): `http://localhost:8082`

## 5. Run Tests

Unit tests (no DB required):

```powershell
cd C:\Projects\civicfix\civicfix_server
dart test test/unit
```

Integration tests (uses `config/test.yaml`):

```powershell
cd C:\Projects\civicfix\civicfix_server
dart test -t integration
```

> Note: `config/test.yaml` points at `localhost:9090` without `dataPath`, so make sure `postgres_test` is running (`docker compose up -d postgres_test`) when executing integration tests.

## 6. How Flutter Connects

`civicfix_flutter` uses the generated typed `Client` from `civicfix_client` (already wired in `civicfix_flutter/lib/client.dart`):

- `client.profile` — `getMyProfile`, `completeMyProfile`, `updateMyProfile`
- `client.complaint` — `listNearbyPublicComplaints`, `listReferenceCities/Departments/Wards`, `createComplaint`, `getMyComplaints`, `getComplaintDetails`, `getComplaintByTrackingCode`, `getComplaintStatusHistory`, `submitFeedback`, `createAttachmentUploadDescription`, `verifyAttachmentUpload`, `getAttachmentDownloadUrl`
- `client.officer` — `getMyWorkload`, `getMyAssignedComplaints`, `updateWorkProgress`, `createResolutionUploadDescription`, `verifyResolutionUpload`
- `client.department` — `listDepartmentComplaints`, `getDepartmentDashboard`, `getAssignedComplaints`, `acceptComplaint`, `scheduleComplaint`, `startComplaintWork`, `resolveComplaint`, `rejectComplaint`, `reassignComplaint`, `listDepartmentOfficers`, `overrideComplaintSeverity`, `linkDuplicateComplaint`, `getSlaAlerts`
- `client.admin` — `getPlatformDashboard`, `getCityDashboard`, `create/update/list Cities, Departments, Wards`, `upsertOfficer`, `setOfficerWardCoverage`, `listOfficers`, `updateUserRole`, `upsertSlaPolicy`, `listSlaPolicies`, `viewAuditLogs`, `listOutboxEvents`, `retryFailedAutomationEvents`, `runSlaMonitor`, `seedHyderabadDemoData`
- `client.notification` — `getMyNotifications`, `markNotificationAsRead`, `markAllNotificationsAsRead`
