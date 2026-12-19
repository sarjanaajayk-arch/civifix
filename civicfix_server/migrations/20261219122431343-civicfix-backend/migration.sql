BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notification" (
    "id" bigserial PRIMARY KEY,
    "recipientUserIdentifier" text NOT NULL,
    "complaintId" bigint,
    "notificationType" text NOT NULL,
    "title" text NOT NULL,
    "message" text NOT NULL,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notification_recipient_idx" ON "app_notification" USING btree ("recipientUserIdentifier", "isRead", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "assignment_history" (
    "id" bigserial PRIMARY KEY,
    "complaintId" bigint NOT NULL,
    "previousOfficerId" bigint,
    "newOfficerId" bigint,
    "assignedByUserIdentifier" text NOT NULL,
    "isManualOverride" boolean NOT NULL DEFAULT false,
    "reason" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "assignment_history_complaint_time_idx" ON "assignment_history" USING btree ("complaintId", "timestamp");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_log" (
    "id" bigserial PRIMARY KEY,
    "actorUserIdentifier" text NOT NULL,
    "action" text NOT NULL,
    "entityType" text NOT NULL,
    "entityId" text NOT NULL,
    "cityId" bigint,
    "departmentId" bigint,
    "detailsJson" text,
    "reason" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "audit_log_entity_idx" ON "audit_log" USING btree ("entityType", "entityId", "createdAt");
CREATE INDEX "audit_log_city_dept_time_idx" ON "audit_log" USING btree ("cityId", "departmentId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "citizen_feedback" (
    "id" bigserial PRIMARY KEY,
    "complaintId" bigint NOT NULL,
    "citizenUserIdentifier" text NOT NULL,
    "rating" bigint NOT NULL,
    "comments" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "citizen_feedback_unique_idx" ON "citizen_feedback" USING btree ("complaintId", "citizenUserIdentifier");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "complaint" (
    "id" bigserial PRIMARY KEY,
    "trackingCode" text NOT NULL,
    "clientRequestId" text,
    "reporterUserIdentifier" text NOT NULL,
    "cityId" bigint NOT NULL,
    "departmentId" bigint,
    "wardId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "issueCategory" text NOT NULL,
    "reportedSeverity" text NOT NULL,
    "verifiedSeverity" text,
    "aiSuggestedSeverity" text,
    "aiSuggestedDepartmentCode" text,
    "aiSuggestedCategory" text,
    "aiConfidence" double precision,
    "aiSummary" text,
    "aiTagsJson" text,
    "aiSuggestedAction" text,
    "aiModelMetadata" text,
    "aiAnalyzedAt" timestamp without time zone,
    "needsManualReview" boolean NOT NULL DEFAULT false,
    "manualReviewReason" text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "address" text,
    "status" text NOT NULL DEFAULT 'submitted'::text,
    "priorityScore" bigint NOT NULL DEFAULT 0,
    "severityBaseScore" bigint NOT NULL DEFAULT 0,
    "independentReportCount" bigint NOT NULL DEFAULT 1,
    "publicImpactScore" bigint NOT NULL DEFAULT 0,
    "waitingTimeScore" bigint NOT NULL DEFAULT 0,
    "assignedOfficerId" bigint,
    "duplicateGroupId" bigint,
    "isCanonicalReport" boolean NOT NULL DEFAULT true,
    "escalationLevel" text NOT NULL DEFAULT 'none'::text,
    "lastEscalatedAt" timestamp without time zone,
    "slaResponseDueAt" timestamp without time zone,
    "slaResolutionDueAt" timestamp without time zone,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "acceptedAt" timestamp without time zone,
    "scheduledAt" timestamp without time zone,
    "inProgressAt" timestamp without time zone,
    "resolvedAt" timestamp without time zone,
    "resolutionNotes" text,
    "rejectionReason" text,
    "reassignmentReason" text
);

-- Indexes
CREATE UNIQUE INDEX "complaint__trackingCode__unique_idx" ON "complaint" USING btree ("trackingCode");
CREATE UNIQUE INDEX "complaint_idempotency_idx" ON "complaint" USING btree ("reporterUserIdentifier", "clientRequestId") NULLS DISTINCT;
CREATE INDEX "complaint_reporter_submitted_idx" ON "complaint" USING btree ("reporterUserIdentifier", "submittedAt");
CREATE INDEX "complaint_city_dept_status_priority_idx" ON "complaint" USING btree ("cityId", "departmentId", "status", "priorityScore");
CREATE INDEX "complaint_city_ward_status_idx" ON "complaint" USING btree ("cityId", "wardId", "status");
CREATE INDEX "complaint_officer_status_idx" ON "complaint" USING btree ("assignedOfficerId", "status");
CREATE INDEX "complaint_geo_idx" ON "complaint" USING btree ("cityId", "latitude", "longitude");
CREATE INDEX "complaint_duplicate_group_idx" ON "complaint" USING btree ("duplicateGroupId");
CREATE INDEX "complaint_sla_due_idx" ON "complaint" USING btree ("status", "slaResolutionDueAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "complaint_attachment" (
    "id" bigserial PRIMARY KEY,
    "complaintId" bigint NOT NULL,
    "uploadedByUserIdentifier" text NOT NULL,
    "storageId" text NOT NULL DEFAULT 'private'::text,
    "storagePath" text NOT NULL,
    "fileName" text NOT NULL,
    "contentType" text NOT NULL,
    "purpose" text NOT NULL DEFAULT 'evidence'::text,
    "isVerified" boolean NOT NULL DEFAULT false,
    "sizeBytes" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "complaint_attachment__storagePath__unique_idx" ON "complaint_attachment" USING btree ("storagePath");
CREATE INDEX "complaint_attachment_complaint_idx" ON "complaint_attachment" USING btree ("complaintId", "purpose");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "complaint_status_history" (
    "id" bigserial PRIMARY KEY,
    "complaintId" bigint NOT NULL,
    "previousStatus" text,
    "newStatus" text NOT NULL,
    "changedByUserIdentifier" text NOT NULL,
    "reason" text,
    "notes" text,
    "timestamp" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "status_history_complaint_time_idx" ON "complaint_status_history" USING btree ("complaintId", "timestamp");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "duplicate_group" (
    "id" bigserial PRIMARY KEY,
    "groupCode" text NOT NULL,
    "cityId" bigint NOT NULL,
    "wardId" bigint NOT NULL,
    "canonicalComplaintId" bigint,
    "issueCategory" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "duplicate_group__groupCode__unique_idx" ON "duplicate_group" USING btree ("groupCode");
CREATE INDEX "duplicate_group_city_ward_idx" ON "duplicate_group" USING btree ("cityId", "wardId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "duplicate_report_link" (
    "id" bigserial PRIMARY KEY,
    "duplicateGroupId" bigint NOT NULL,
    "canonicalComplaintId" bigint NOT NULL,
    "duplicateComplaintId" bigint NOT NULL,
    "relationType" text NOT NULL,
    "similarityScore" double precision,
    "linkedByUserIdentifier" text NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "duplicate_link_duplicate_unique_idx" ON "duplicate_report_link" USING btree ("duplicateComplaintId");
CREATE INDEX "duplicate_link_group_idx" ON "duplicate_report_link" USING btree ("duplicateGroupId");
CREATE INDEX "duplicate_link_canonical_idx" ON "duplicate_report_link" USING btree ("canonicalComplaintId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "n8n_outbox_event" (
    "id" bigserial PRIMARY KEY,
    "eventId" text NOT NULL,
    "eventType" text NOT NULL,
    "aggregateType" text NOT NULL,
    "aggregateId" text NOT NULL,
    "payloadJson" text NOT NULL,
    "deliveryStatus" text NOT NULL DEFAULT 'pending'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "maxAttempts" bigint NOT NULL DEFAULT 5,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastAttemptAt" timestamp without time zone,
    "nextAttemptAt" timestamp without time zone,
    "deliveredAt" timestamp without time zone,
    "lastError" text
);

-- Indexes
CREATE UNIQUE INDEX "n8n_outbox_event__eventId__unique_idx" ON "n8n_outbox_event" USING btree ("eventId");
CREATE INDEX "n8n_outbox_status_next_idx" ON "n8n_outbox_event" USING btree ("deliveryStatus", "nextAttemptAt");
CREATE INDEX "n8n_outbox_aggregate_idx" ON "n8n_outbox_event" USING btree ("aggregateType", "aggregateId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "officer" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint NOT NULL,
    "cityId" bigint NOT NULL,
    "departmentId" bigint NOT NULL,
    "designation" text NOT NULL,
    "maxActiveComplaints" bigint NOT NULL DEFAULT 10,
    "isAvailable" boolean NOT NULL DEFAULT true,
    "isActive" boolean NOT NULL DEFAULT true,
    "lastAssignedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "officer_user_profile_unique_idx" ON "officer" USING btree ("userProfileId");
CREATE INDEX "officer_city_dept_active_idx" ON "officer" USING btree ("cityId", "departmentId", "isActive", "isAvailable");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "officer_ward_coverage" (
    "id" bigserial PRIMARY KEY,
    "officerId" bigint NOT NULL,
    "wardId" bigint NOT NULL,
    "isPrimary" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "officer_ward_unique_idx" ON "officer_ward_coverage" USING btree ("officerId", "wardId");
CREATE INDEX "officer_ward_ward_idx" ON "officer_ward_coverage" USING btree ("wardId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "processed_integration_event" (
    "id" bigserial PRIMARY KEY,
    "eventId" text NOT NULL,
    "route" text NOT NULL,
    "payloadHash" text NOT NULL,
    "responseJson" text NOT NULL,
    "processedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "processed_integration_event__eventId__unique_idx" ON "processed_integration_event" USING btree ("eventId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sla_policy" (
    "id" bigserial PRIMARY KEY,
    "cityId" bigint NOT NULL,
    "departmentId" bigint,
    "severity" text NOT NULL,
    "responseTargetMinutes" bigint NOT NULL,
    "resolutionTargetMinutes" bigint NOT NULL,
    "warningThresholdPercent" bigint NOT NULL DEFAULT 75,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "sla_policy_lookup_idx" ON "sla_policy" USING btree ("cityId", "departmentId", "severity", "isActive");
CREATE UNIQUE INDEX "sla_policy_unique_scope_idx" ON "sla_policy" USING btree ("cityId", "departmentId", "severity") NULLS NOT DISTINCT;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserIdentifier" text NOT NULL,
    "fullName" text NOT NULL,
    "phoneNumber" text,
    "role" text NOT NULL DEFAULT 'citizen'::text,
    "cityId" bigint,
    "departmentId" bigint,
    "wardId" bigint,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile__authUserIdentifier__unique_idx" ON "user_profile" USING btree ("authUserIdentifier");
CREATE INDEX "user_profile_role_city_idx" ON "user_profile" USING btree ("role", "cityId");
CREATE INDEX "user_profile_dept_idx" ON "user_profile" USING btree ("departmentId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "ward" ADD COLUMN "centerLatitude" double precision;
ALTER TABLE "ward" ADD COLUMN "centerLongitude" double precision;
ALTER TABLE "ward" ADD COLUMN "boundaryGeoJson" text;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_notification"
    ADD CONSTRAINT "app_notification_fk_0"
    FOREIGN KEY("complaintId")
    REFERENCES "complaint"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "assignment_history"
    ADD CONSTRAINT "assignment_history_fk_0"
    FOREIGN KEY("complaintId")
    REFERENCES "complaint"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assignment_history"
    ADD CONSTRAINT "assignment_history_fk_1"
    FOREIGN KEY("previousOfficerId")
    REFERENCES "officer"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assignment_history"
    ADD CONSTRAINT "assignment_history_fk_2"
    FOREIGN KEY("newOfficerId")
    REFERENCES "officer"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "citizen_feedback"
    ADD CONSTRAINT "citizen_feedback_fk_0"
    FOREIGN KEY("complaintId")
    REFERENCES "complaint"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "complaint"
    ADD CONSTRAINT "complaint_fk_0"
    FOREIGN KEY("cityId")
    REFERENCES "city"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "complaint"
    ADD CONSTRAINT "complaint_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "complaint"
    ADD CONSTRAINT "complaint_fk_2"
    FOREIGN KEY("wardId")
    REFERENCES "ward"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "complaint"
    ADD CONSTRAINT "complaint_fk_3"
    FOREIGN KEY("assignedOfficerId")
    REFERENCES "officer"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "complaint"
    ADD CONSTRAINT "complaint_fk_4"
    FOREIGN KEY("duplicateGroupId")
    REFERENCES "duplicate_group"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "complaint_attachment"
    ADD CONSTRAINT "complaint_attachment_fk_0"
    FOREIGN KEY("complaintId")
    REFERENCES "complaint"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "complaint_status_history"
    ADD CONSTRAINT "complaint_status_history_fk_0"
    FOREIGN KEY("complaintId")
    REFERENCES "complaint"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "duplicate_group"
    ADD CONSTRAINT "duplicate_group_fk_0"
    FOREIGN KEY("cityId")
    REFERENCES "city"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "duplicate_group"
    ADD CONSTRAINT "duplicate_group_fk_1"
    FOREIGN KEY("wardId")
    REFERENCES "ward"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "duplicate_report_link"
    ADD CONSTRAINT "duplicate_report_link_fk_0"
    FOREIGN KEY("duplicateGroupId")
    REFERENCES "duplicate_group"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "duplicate_report_link"
    ADD CONSTRAINT "duplicate_report_link_fk_1"
    FOREIGN KEY("canonicalComplaintId")
    REFERENCES "complaint"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "duplicate_report_link"
    ADD CONSTRAINT "duplicate_report_link_fk_2"
    FOREIGN KEY("duplicateComplaintId")
    REFERENCES "complaint"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "officer"
    ADD CONSTRAINT "officer_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "officer"
    ADD CONSTRAINT "officer_fk_1"
    FOREIGN KEY("cityId")
    REFERENCES "city"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "officer"
    ADD CONSTRAINT "officer_fk_2"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "officer_ward_coverage"
    ADD CONSTRAINT "officer_ward_coverage_fk_0"
    FOREIGN KEY("officerId")
    REFERENCES "officer"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "officer_ward_coverage"
    ADD CONSTRAINT "officer_ward_coverage_fk_1"
    FOREIGN KEY("wardId")
    REFERENCES "ward"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "sla_policy"
    ADD CONSTRAINT "sla_policy_fk_0"
    FOREIGN KEY("cityId")
    REFERENCES "city"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "sla_policy"
    ADD CONSTRAINT "sla_policy_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_profile"
    ADD CONSTRAINT "user_profile_fk_0"
    FOREIGN KEY("cityId")
    REFERENCES "city"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_profile"
    ADD CONSTRAINT "user_profile_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_profile"
    ADD CONSTRAINT "user_profile_fk_2"
    FOREIGN KEY("wardId")
    REFERENCES "ward"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR civicfix
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('civicfix', '20261219122431343-civicfix-backend', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122431343-civicfix-backend', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
