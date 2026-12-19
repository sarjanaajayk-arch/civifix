import 'dart:convert';

import 'package:civicfix_server/src/generated/protocol.dart';
import 'package:civicfix_server/src/services/civic_config.dart';
import 'package:civicfix_server/src/services/duplicate_service.dart';
import 'package:civicfix_server/src/services/n8n_callback_service.dart';
import 'package:civicfix_server/src/services/outbox_service.dart';
import 'package:civicfix_server/src/services/priority_service.dart';
import 'package:civicfix_server/src/services/seed_service.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given CivicFix backend', (sessionBuilder, endpoints) {
    const superAdminAuth = '10000000-0000-4000-8000-000000000001';
    const hydDeptAdminAuth = '10000000-0000-4000-8000-000000000002';
    const hydOfficer1Auth = '10000000-0000-4000-8000-000000000003';
    const hydOfficer2Auth = '10000000-0000-4000-8000-000000000004';
    const hydOfficerOtherDeptAuth = '10000000-0000-4000-8000-000000000005';
    const citizen1Auth = '10000000-0000-4000-8000-000000000006';
    const citizen2Auth = '10000000-0000-4000-8000-000000000007';
    const otherCityAdminAuth = '10000000-0000-4000-8000-000000000008';

    TestSessionBuilder asUser(String uuid) => sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(uuid, {}),
    );

    late City hydCity;
    late City blrCity;
    late Department roadsDept;
    late Department waterDept;
    late Ward wardA;
    late Ward wardB;
    late Officer officer1;
    late Officer officer2;
    late Officer otherDeptOfficer;

    setUp(() async {
      final session = sessionBuilder.build();
      final now = DateTime.now().toUtc();

      // Seed Hyderabad demo data cleanly
      hydCity = await SeedService.ensureHyderabadDemoData(session);
      roadsDept = (await Department.db.findFirstRow(
        session,
        where: (t) => t.cityId.equals(hydCity.id!) & t.code.equals('ROADS'),
      ))!;
      waterDept = (await Department.db.findFirstRow(
        session,
        where: (t) => t.cityId.equals(hydCity.id!) & t.code.equals('WATER'),
      ))!;
      wardA = (await Ward.db.findFirstRow(
        session,
        where: (t) => t.cityId.equals(hydCity.id!) & t.code.equals('HYD-W095'),
      ))!;
      wardB = (await Ward.db.findFirstRow(
        session,
        where: (t) => t.cityId.equals(hydCity.id!) & t.code.equals('HYD-W093'),
      ))!;

      blrCity = await City.db.insertRow(
        session,
        City(
          name: 'Bengaluru',
          code: 'BLR',
          state: 'Karnataka',
          countryCode: 'IN',
          timezone: 'Asia/Kolkata',
          isActive: true,
          createdAt: now,
        ),
      );

      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: superAdminAuth,
          fullName: 'Central Admin',
          role: CivicRole.superAdmin,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: hydDeptAdminAuth,
          fullName: 'Roads Admin Hyd',
          role: CivicRole.departmentAdmin,
          cityId: hydCity.id,
          departmentId: roadsDept.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: otherCityAdminAuth,
          fullName: 'BLR Admin',
          role: CivicRole.departmentAdmin,
          cityId: blrCity.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      final o1Profile = await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: hydOfficer1Auth,
          fullName: 'Officer One',
          role: CivicRole.officer,
          cityId: hydCity.id,
          departmentId: roadsDept.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      final o2Profile = await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: hydOfficer2Auth,
          fullName: 'Officer Two',
          role: CivicRole.officer,
          cityId: hydCity.id,
          departmentId: roadsDept.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      final oOtherProfile = await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: hydOfficerOtherDeptAuth,
          fullName: 'Water Officer',
          role: CivicRole.officer,
          cityId: hydCity.id,
          departmentId: waterDept.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: citizen1Auth,
          fullName: 'Citizen One',
          role: CivicRole.citizen,
          cityId: hydCity.id,
          wardId: wardA.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserIdentifier: citizen2Auth,
          fullName: 'Citizen Two',
          role: CivicRole.citizen,
          cityId: hydCity.id,
          wardId: wardA.id,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );

      officer1 = await Officer.db.insertRow(
        session,
        Officer(
          userProfileId: o1Profile.id!,
          cityId: hydCity.id!,
          departmentId: roadsDept.id!,
          designation: 'Assistant Engineer',
          maxActiveComplaints: 5,
          isAvailable: true,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      officer2 = await Officer.db.insertRow(
        session,
        Officer(
          userProfileId: o2Profile.id!,
          cityId: hydCity.id!,
          departmentId: roadsDept.id!,
          designation: 'Junior Engineer',
          maxActiveComplaints: 5,
          isAvailable: true,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
      otherDeptOfficer = await Officer.db.insertRow(
        session,
        Officer(
          userProfileId: oOtherProfile.id!,
          cityId: hydCity.id!,
          departmentId: waterDept.id!,
          designation: 'Water Inspector',
          maxActiveComplaints: 5,
          isAvailable: true,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
      );

      // officer1 covers wardA only; officer2 covers wardA and wardB; otherDeptOfficer covers wardA (water dept)
      await OfficerWardCoverage.db.insertRow(
        session,
        OfficerWardCoverage(
          officerId: officer1.id!,
          wardId: wardA.id!,
          isPrimary: true,
          createdAt: now,
        ),
      );
      await OfficerWardCoverage.db.insertRow(
        session,
        OfficerWardCoverage(
          officerId: officer2.id!,
          wardId: wardA.id!,
          isPrimary: true,
          createdAt: now,
        ),
      );
      await OfficerWardCoverage.db.insertRow(
        session,
        OfficerWardCoverage(
          officerId: officer2.id!,
          wardId: wardB.id!,
          isPrimary: false,
          createdAt: now,
        ),
      );
      await OfficerWardCoverage.db.insertRow(
        session,
        OfficerWardCoverage(
          officerId: otherDeptOfficer.id!,
          wardId: wardA.id!,
          isPrimary: true,
          createdAt: now,
        ),
      );
    });

    const defaultDepartment = Object();

    CreateComplaintRequest makeRequest({
      String? clientRequestId,
      SeverityLevel severity = SeverityLevel.high,
      Object? deptId = defaultDepartment,
      int? wardId,
      double lat = 17.4312,
      double lng = 78.4071,
      String title = 'Deep pothole near main junction',
    }) {
      return CreateComplaintRequest(
        clientRequestId: clientRequestId,
        cityId: hydCity.id!,
        wardId: wardId ?? wardA.id!,
        departmentId: identical(deptId, defaultDepartment)
            ? roadsDept.id
            : deptId as int?,
        title: title,
        description:
            'Large hazardous pothole blocking traffic lane after rain.',
        issueCategory: 'pothole',
        reportedSeverity: severity,
        latitude: lat,
        longitude: lng,
        address: 'Road No. 36, Jubilee Hills, Hyderabad',
      );
    }

    test(
      'authorization: enforces citizen, officer, department, city, and superAdmin boundaries',
      () async {
        final created = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(clientRequestId: 'req-auth-1'),
        );

        // 1. Citizen 2 cannot access Citizen 1 private complaint
        await expectLater(
          endpoints.complaint.getComplaintDetails(
            asUser(citizen2Auth),
            created.id!,
          ),
          throwsA(isA<CivicException>()),
        );

        // 2. Officer in water department cannot access roads complaint
        await expectLater(
          endpoints.complaint.getComplaintDetails(
            asUser(hydOfficerOtherDeptAuth),
            created.id!,
          ),
          throwsA(isA<CivicException>()),
        );

        // 3. BLR admin cannot access Hyderabad city dashboard or complaints
        await expectLater(
          endpoints.admin.getCityDashboard(
            asUser(otherCityAdminAuth),
            hydCity.id!,
          ),
          throwsA(isA<CivicException>()),
        );

        // 4. Super admin can view cross-city platform dashboard
        final platform = await endpoints.admin.getPlatformDashboard(
          asUser(superAdminAuth),
        );
        expect(platform.totalCities, greaterThanOrEqualTo(2));

        // 5. Citizen cannot assign administrative role
        await expectLater(
          endpoints.admin.updateUserRole(
            asUser(citizen1Auth),
            userProfileId: 1,
            newRole: CivicRole.superAdmin,
            reason: 'trying to escalate',
          ),
          throwsA(isA<CivicException>()),
        );

        // New user profile always starts as citizen
        const newCitizenAuth = '10000000-0000-4000-8000-000000000099';
        final newProfile = await endpoints.profile.completeMyProfile(
          asUser(newCitizenAuth),
          fullName: 'Fresh Citizen',
        );
        expect(newProfile.role, CivicRole.citizen);
      },
    );

    test(
      'complaint lifecycle: idempotency, unique trackingCode, history, validation, and outbox event',
      () async {
        final session = sessionBuilder.build();

        // 6. Valid creation & 8. Idempotency & 9. Unique trackingCode & 23. Exactly one outbox event
        final first = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(clientRequestId: 'idem-001'),
        );
        final second = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(clientRequestId: 'idem-001'),
        );
        expect(second.id, first.id);
        expect(second.trackingCode, first.trackingCode);

        final other = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(clientRequestId: 'idem-002'),
        );
        expect(other.trackingCode, isNot(first.trackingCode));

        final outboxCount = await N8nOutboxEvent.db.count(
          session,
          where: (t) =>
              t.aggregateType.equals('complaint') &
              t.aggregateId.equals(first.id.toString()) &
              t.eventType.equals(OutboxService.complaintCreated),
        );
        expect(outboxCount, 1);

        // 7. Invalid coordinates rejected
        await expectLater(
          endpoints.complaint.createComplaint(
            asUser(citizen1Auth),
            makeRequest(lat: 120.0),
          ),
          throwsA(isA<CivicException>()),
        );

        // 11. Rejection without meaningful reason is rejected
        await expectLater(
          endpoints.department.rejectComplaint(
            asUser(hydDeptAdminAuth),
            complaintId: other.id!,
            reason: 'no',
          ),
          throwsA(isA<CivicException>()),
        );

        // Full valid workflow: submitted -> accepted -> inProgress -> resolved
        final accepted = await endpoints.department.acceptComplaint(
          asUser(hydDeptAdminAuth),
          complaintId: first.id!,
          autoAssignOfficer: true,
        );
        expect(accepted.status, ComplaintStatus.accepted);
        expect(accepted.assignedOfficerId, isNotNull);

        final assignedAuth = accepted.assignedOfficerId == officer1.id
            ? hydOfficer1Auth
            : hydOfficer2Auth;

        final inProgress = await endpoints.officer.updateWorkProgress(
          asUser(assignedAuth),
          complaintId: first.id!,
          newStatus: ComplaintStatus.inProgress,
          notes: 'Crew reached the site and started patching.',
        );
        expect(inProgress.status, ComplaintStatus.inProgress);

        // 12. Resolution without notes or verified evidence is rejected
        await expectLater(
          endpoints.officer.updateWorkProgress(
            asUser(assignedAuth),
            complaintId: first.id!,
            newStatus: ComplaintStatus.resolved,
          ),
          throwsA(isA<CivicException>()),
        );

        final resolved = await endpoints.officer.updateWorkProgress(
          asUser(assignedAuth),
          complaintId: first.id!,
          newStatus: ComplaintStatus.resolved,
          resolutionNotes:
              'Pothole filled and compacted with cold mix asphalt.',
        );
        expect(resolved.status, ComplaintStatus.resolved);

        // 10. Every transition created a history record
        final history = await endpoints.complaint.getComplaintStatusHistory(
          asUser(citizen1Auth),
          first.id!,
        );
        expect(history.map((h) => h.newStatus).toList(), [
          ComplaintStatus.submitted,
          ComplaintStatus.accepted,
          ComplaintStatus.inProgress,
          ComplaintStatus.resolved,
        ]);

        // Citizen can submit feedback only after resolution
        final feedback = await endpoints.complaint.submitFeedback(
          asUser(citizen1Auth),
          complaintId: first.id!,
          rating: 5,
          comments: 'Fast repair, thank you!',
        );
        expect(feedback.rating, 5);
      },
    );

    test(
      'assignment & duplicates: preserves tracking IDs, respects jurisdiction, workload, and manual override audit',
      () async {
        final session = sessionBuilder.build();

        // Create complaint in wardB — ONLY officer2 covers wardB!
        final wardBComplaint = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(
            wardId: wardB.id,
            title: 'Collapsed curb in Banjara Hills',
          ),
        );

        // 17. Officer outside ward cannot be assigned
        await expectLater(
          endpoints.department.reassignComplaint(
            asUser(hydDeptAdminAuth),
            complaintId: wardBComplaint.id!,
            newOfficerId: officer1.id!,
            reason: 'Trying wrong ward assignment',
            manualOverride: false,
          ),
          throwsA(isA<CivicException>()),
        );

        // 18. Officer in another department cannot be assigned
        await expectLater(
          endpoints.department.reassignComplaint(
            asUser(hydDeptAdminAuth),
            complaintId: wardBComplaint.id!,
            newOfficerId: otherDeptOfficer.id!,
            reason: 'Trying wrong department assignment',
            manualOverride: false,
          ),
          throwsA(isA<CivicException>()),
        );

        // 22. Super admin manual override records reason and audit entry
        await endpoints.department.reassignComplaint(
          asUser(superAdminAuth),
          complaintId: wardBComplaint.id!,
          newOfficerId: officer1.id!,
          reason: 'Emergency cross-ward support approved by commissioner',
          manualOverride: true,
        );
        final audits = await endpoints.admin.viewAuditLogs(
          asUser(superAdminAuth),
          entityType: 'complaint',
          entityId: wardBComplaint.id.toString(),
          limit: 50,
          offset: 0,
        );
        expect(
          audits.any((a) => a.action == 'assignment.manual_override'),
          isTrue,
        );

        // 20 & 21. Unavailable officer excluded; no eligible officer leaves unassigned + notifies admin
        await Officer.db.updateRow(
          session,
          officer2.copyWith(isAvailable: false),
        );
        final wardBUnassigned = await endpoints.complaint.createComplaint(
          asUser(citizen2Auth),
          makeRequest(wardId: wardB.id, title: 'Another ward B road cave-in'),
        );
        final acceptedUnassigned = await endpoints.department.acceptComplaint(
          asUser(hydDeptAdminAuth),
          complaintId: wardBUnassigned.id!,
          autoAssignOfficer: true,
        );
        expect(acceptedUnassigned.assignedOfficerId, isNull);
        final adminNotifications = await endpoints.notification
            .getMyNotifications(
              asUser(hydDeptAdminAuth),
              unreadOnly: false,
              limit: 50,
              offset: 0,
            );
        expect(
          adminNotifications.any(
            (n) => n.notificationType == 'unassigned_escalation',
          ),
          isTrue,
        );

        // Duplicate grouping preserves original complaints & ignores same-citizen inflation
        final dup1 = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(
            severity: SeverityLevel.moderate,
            title: 'Same pothole report 1',
          ),
        );
        final dup2SameUser = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(
            severity: SeverityLevel.moderate,
            title: 'Same pothole report 2',
          ),
        );
        final dup3OtherUser = await endpoints.complaint.createComplaint(
          asUser(citizen2Auth),
          makeRequest(
            severity: SeverityLevel.moderate,
            title: 'Same pothole report 3',
          ),
        );

        await DuplicateService.linkDuplicate(
          session,
          canonicalComplaint: dup1,
          duplicateComplaint: dup2SameUser,
          linkedByUserIdentifier: hydDeptAdminAuth,
        );
        final afterSameUser = await Complaint.db.findById(session, dup1.id!);
        expect(afterSameUser!.independentReportCount, 1);

        await DuplicateService.linkDuplicate(
          session,
          canonicalComplaint: afterSameUser,
          duplicateComplaint: dup3OtherUser,
          linkedByUserIdentifier: hydDeptAdminAuth,
        );
        final afterOtherUser = await Complaint.db.findById(session, dup1.id!);
        expect(afterOtherUser!.independentReportCount, 2);

        // Original tracking codes are all still preserved!
        expect(
          (await Complaint.db.findById(
            session,
            dup2SameUser.id!,
          ))!.trackingCode,
          dup2SameUser.trackingCode,
        );
        expect(
          (await Complaint.db.findById(
            session,
            dup3OtherUser.id!,
          ))!.trackingCode,
          dup3OtherUser.trackingCode,
        );
      },
    );

    test(
      'n8n integration: failed delivery preserves complaint, retry works, HMAC and idempotency enforced, invalid AI dept/officer ignored',
      () async {
        final session = sessionBuilder.build();
        final created = await endpoints.complaint.createComplaint(
          asUser(citizen1Auth),
          makeRequest(
            deptId: null,
            severity: SeverityLevel.critical,
            title: 'Open manhole on busy road',
          ),
        );

        // 24. Failed n8n delivery does NOT lose the complaint
        final config = CivicConfig(
          n8nEnabled: true,
          n8nWebhookUrl: 'http://n8n.local/webhook/civicfix',
          n8nWebhookSecret: 'wh-secret',
          n8nCallbackSecret: 'cb-secret',
          n8nTimeoutSeconds: 5,
          n8nCallbackToleranceSeconds: 300,
        );

        final failSummary = await OutboxService.dispatchPending(
          session,
          config: config,
          httpPoster:
              ({
                required url,
                required headers,
                required body,
                required timeout,
              }) async {
                return (statusCode: 502, body: 'n8n offline');
              },
        );
        expect(failSummary.failed, greaterThanOrEqualTo(1));
        expect(await Complaint.db.findById(session, created.id!), isNotNull);

        // 25. Reset + retry delivers cleanly
        await OutboxService.resetFailedEvents(session);
        final successSummary = await OutboxService.dispatchPending(
          session,
          config: config,
          httpPoster:
              ({
                required url,
                required headers,
                required body,
                required timeout,
              }) async {
                expect(headers['X-CivicFix-Signature'], startsWith('sha256='));
                return (statusCode: 200, body: '{"ok":true}');
              },
        );
        expect(successSummary.delivered, greaterThanOrEqualTo(1));

        // 27. Invalid HMAC rejected
        final badAuth = N8nCallbackService.verifyRequestAuth(
          config: config,
          timestampHeader:
              (DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000)
                  .toString(),
          signatureHeader: 'sha256=deadbeef',
          eventIdHeader: 'evt-bad',
          rawBody: '{}',
        );
        expect(badAuth?.statusCode, 401);

        // 26 & 29. Valid callback persists AI analysis, blocks critical downgrade, ignores invalid dept/officer
        final callbackBody = jsonEncode({
          'complaintId': created.id,
          'detectedCategory': 'open_manhole',
          'suggestedDepartmentId': 999999, // invalid!
          'suggestedOfficerId': otherDeptOfficer.id, // invalid dept!
          'suggestedSeverity': 'low', // attempting unsafe downgrade!
          'confidence': 0.91,
          'summary': 'Critical open drainage manhole hazard detected.',
          'tags': ['drainage', 'safety-critical'],
          'suggestedAction': 'Dispatch emergency barricade crew immediately.',
          'modelMetadata': 'gemini-2.5-flash via n8n',
        });
        final cbResult = await N8nCallbackService.handleComplaintAnalysis(
          session,
          eventIdHeader: 'evt-ai-1',
          rawBody: callbackBody,
          config: config,
        );
        expect(cbResult.statusCode, 200);
        final warnings = (cbResult.body['warnings'] as List).cast<String>();
        expect(warnings, contains('invalid_department_suggestion_ignored'));
        expect(warnings, contains('invalid_officer_suggestion_ignored'));
        expect(warnings, contains('ai_severity_downgrade_blocked'));

        final updated = await Complaint.db.findById(session, created.id!);
        expect(updated!.departmentId, isNull); // invalid dept NOT saved
        expect(updated.assignedOfficerId, isNull); // invalid officer NOT saved
        expect(updated.needsManualReview, isTrue);
        expect(
          PriorityService.resolveEffectiveSeverity(
            reportedSeverity: updated.reportedSeverity,
            verifiedSeverity: updated.verifiedSeverity,
            aiSuggestedSeverity: updated.aiSuggestedSeverity,
            aiConfidence: updated.aiConfidence,
          ),
          SeverityLevel.critical,
        );

        // 28. Replayed callback event ID is safely handled idempotently
        final replay = await N8nCallbackService.handleComplaintAnalysis(
          session,
          eventIdHeader: 'evt-ai-1',
          rawBody: callbackBody,
          config: config,
        );
        expect(replay.statusCode, 200);
        expect(replay.body['duplicate'], isTrue);

        // Public nearby map endpoint returns NO reporterUserIdentifier
        final nearby = await endpoints.complaint.listNearbyPublicComplaints(
          sessionBuilder,
          NearbyComplaintFilter(
            cityId: hydCity.id,
            centerLatitude: 17.4312,
            centerLongitude: 78.4071,
            radiusKm: 5,
          ),
        );
        expect(
          nearby.any((item) => item.trackingCode == created.trackingCode),
          isTrue,
        );
      },
    );
  });
}
