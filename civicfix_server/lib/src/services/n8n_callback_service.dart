import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'assignment_service.dart';
import 'audit_service.dart';
import 'civic_config.dart';
import 'crypto_utils.dart';
import 'duplicate_service.dart';
import 'outbox_service.dart';
import 'priority_service.dart';
import 'sla_service.dart';

class CallbackHttpResult {
  const CallbackHttpResult({
    required this.statusCode,
    required this.body,
  });

  final int statusCode;
  final Map<String, dynamic> body;
}

/// Validates and processes inbound HMAC-signed n8n callbacks.
///
/// Guarantees:
/// - Rejects missing/invalid HMAC signatures (constant-time compare)
/// - Rejects stale/future timestamps outside tolerance
/// - Handles duplicate/replayed `X-CivicFix-Event-Id` safely & idempotently
/// - Never blindly trusts AI-suggested department IDs, officer IDs, or severity
///   downgrades on safety-critical reports
/// - Persists AI metadata, recalculates authoritative priority, runs safe
///   officer assignment, and records audit + outbox entries
class N8nCallbackService {
  N8nCallbackService._();

  static const String systemActor = 'system:n8n-integration';

  static CallbackHttpResult? verifyRequestAuth({
    required CivicConfig config,
    required String? timestampHeader,
    required String? signatureHeader,
    required String? eventIdHeader,
    required String rawBody,
    DateTime? now,
  }) {
    if (!config.canVerifyCallbacks) {
      return const CallbackHttpResult(
        statusCode: 503,
        body: <String, dynamic>{
          'error': 'callback_secret_not_configured',
          'message': 'N8N_CALLBACK_SECRET is not configured on the server.',
        },
      );
    }
    if (timestampHeader == null ||
        signatureHeader == null ||
        eventIdHeader == null ||
        eventIdHeader.trim().isEmpty) {
      return const CallbackHttpResult(
        statusCode: 401,
        body: <String, dynamic>{
          'error': 'missing_signature_headers',
          'message':
              'Required headers: X-CivicFix-Timestamp, X-CivicFix-Signature, X-CivicFix-Event-Id.',
        },
      );
    }

    final validTimestamp = CivicCrypto.isTimestampValid(
      timestampHeader: timestampHeader,
      now: now ?? DateTime.now().toUtc(),
      toleranceSeconds: config.n8nCallbackToleranceSeconds,
    );
    if (!validTimestamp) {
      return const CallbackHttpResult(
        statusCode: 401,
        body: <String, dynamic>{
          'error': 'timestamp_out_of_range',
          'message':
              'Webhook timestamp is expired or outside allowed clock skew.',
        },
      );
    }

    final validSig = CivicCrypto.verifyWebhookSignature(
      secret: config.n8nCallbackSecret!,
      timestamp: timestampHeader,
      eventId: eventIdHeader.trim(),
      rawBody: rawBody,
      providedSignature: signatureHeader,
    );
    if (!validSig) {
      return const CallbackHttpResult(
        statusCode: 401,
        body: <String, dynamic>{
          'error': 'invalid_signature',
          'message': 'HMAC-SHA256 webhook signature verification failed.',
        },
      );
    }

    return null;
  }

  static Future<CallbackHttpResult> handleComplaintAnalysis(
    Session session, {
    required String eventIdHeader,
    required String rawBody,
    required CivicConfig config,
    String route = '/api/integrations/n8n/complaint-analysis',
    DateTime? now,
  }) async {
    final eventId = eventIdHeader.trim();
    final payloadHash = CivicCrypto.sha256Hex(rawBody);
    final referenceNow = (now ?? DateTime.now().toUtc()).toUtc();

    final existing = await ProcessedIntegrationEvent.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(eventId),
    );
    if (existing != null) {
      return CallbackHttpResult(
        statusCode: 200,
        body: <String, dynamic>{
          'status': 'already_processed',
          'eventId': eventId,
          'duplicate': true,
          'previousResponse': jsonDecode(existing.responseJson),
        },
      );
    }

    final Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(rawBody);
      if (decoded is! Map<String, dynamic>) {
        return const CallbackHttpResult(
          statusCode: 400,
          body: <String, dynamic>{
            'error': 'invalid_payload',
            'message': 'JSON body must be an object.',
          },
        );
      }
      payload = decoded;
    } catch (_) {
      return const CallbackHttpResult(
        statusCode: 400,
        body: <String, dynamic>{
          'error': 'invalid_json',
          'message': 'Request body is not valid JSON.',
        },
      );
    }

    final complaintIdRaw = payload['complaintId'];
    final complaintId = complaintIdRaw is int
        ? complaintIdRaw
        : int.tryParse(complaintIdRaw?.toString() ?? '');
    if (complaintId == null || complaintId <= 0) {
      return const CallbackHttpResult(
        statusCode: 400,
        body: <String, dynamic>{
          'error': 'invalid_complaint_id',
          'message': 'A valid integer complaintId is required.',
        },
      );
    }

    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      return CallbackHttpResult(
        statusCode: 404,
        body: <String, dynamic>{
          'error': 'complaint_not_found',
          'message': 'Complaint #$complaintId was not found.',
        },
      );
    }

    final suggestedSeverity = _parseSeverity(payload['suggestedSeverity']);
    final confidenceRaw = payload['confidence'];
    final confidence = confidenceRaw is num
        ? confidenceRaw.toDouble()
        : (confidenceRaw is String
              ? double.tryParse(confidenceRaw.trim())
              : null);
    if (confidence != null && (confidence < 0.0 || confidence > 1.0)) {
      return const CallbackHttpResult(
        statusCode: 400,
        body: <String, dynamic>{
          'error': 'invalid_confidence',
          'message': 'confidence must be between 0.0 and 1.0.',
        },
      );
    }

    final suggestedCategory = _cleanString(payload['detectedCategory']);
    final suggestedDeptCode = _cleanString(payload['suggestedDepartmentCode']);
    final suggestedDeptId = _parsePositiveInt(payload['suggestedDepartmentId']);
    final suggestedOfficerId = _parsePositiveInt(payload['suggestedOfficerId']);
    final aiSummary = _cleanString(payload['summary']);
    final aiSuggestedAction = _cleanString(payload['suggestedAction']);
    final modelMetadata = _cleanString(payload['modelMetadata']);
    final tagsList = payload['tags'] is List
        ? (payload['tags'] as List).map((e) => e.toString()).toList()
        : null;
    final duplicateCandidates = payload['duplicateCandidateIds'] is List
        ? (payload['duplicateCandidateIds'] as List)
              .map((e) => int.tryParse(e.toString()))
              .whereType<int>()
              .toList()
        : const <int>[];
    final autoAssignRequested = payload['autoAssign'] != false;

    final warnings = <String>[];
    var needsManualReview =
        confidence == null || confidence < config.aiLowConfidenceThreshold;
    final manualReasons = <String>[];
    if (confidence == null || confidence < config.aiLowConfidenceThreshold) {
      manualReasons.add('Low or missing AI confidence score.');
    }

    // Never allow AI to silently downgrade a high/critical reported issue.
    if (suggestedSeverity != null &&
        PriorityService.severityRank(complaint.reportedSeverity) >=
            PriorityService.severityRank(SeverityLevel.high) &&
        PriorityService.severityRank(suggestedSeverity) <
            PriorityService.severityRank(complaint.reportedSeverity)) {
      needsManualReview = true;
      manualReasons.add(
        'AI suggested lower severity (${suggestedSeverity.name}) than citizen report (${complaint.reportedSeverity.name}).',
      );
      warnings.add('ai_severity_downgrade_blocked');
    }

    // Validate suggested department within the complaint's own city only!
    int? validatedDepartmentId = complaint.departmentId;
    if (suggestedDeptId != null || suggestedDeptCode != null) {
      Department? dept;
      if (suggestedDeptId != null) {
        dept = await Department.db.findById(session, suggestedDeptId);
      } else if (suggestedDeptCode != null) {
        dept = await Department.db.findFirstRow(
          session,
          where: (t) =>
              t.cityId.equals(complaint.cityId) &
              t.code.ilike(suggestedDeptCode) &
              t.isActive.equals(true),
        );
      }

      if (dept != null && dept.isActive && dept.cityId == complaint.cityId) {
        if (complaint.departmentId == null ||
            (confidence ?? 0.0) >= config.aiLowConfidenceThreshold) {
          validatedDepartmentId = dept.id;
        }
      } else {
        warnings.add('invalid_department_suggestion_ignored');
        needsManualReview = true;
        manualReasons.add(
          'AI-suggested department does not exist or does not belong to city #${complaint.cityId}.',
        );
      }
    }

    // Validate AI-suggested officer strictly (never blindly saved!).
    int? validatedOfficerId;
    if (suggestedOfficerId != null) {
      final officer = await Officer.db.findById(session, suggestedOfficerId);
      final targetDept = validatedDepartmentId ?? complaint.departmentId;
      final hasCoverage = officer == null
          ? false
          : await OfficerWardCoverage.db.findFirstRow(
                  session,
                  where: (t) =>
                      t.officerId.equals(officer.id!) &
                      t.wardId.equals(complaint.wardId),
                ) !=
                null;
      if (officer != null &&
          officer.isActive &&
          officer.isAvailable &&
          officer.cityId == complaint.cityId &&
          targetDept != null &&
          officer.departmentId == targetDept &&
          hasCoverage) {
        validatedOfficerId = officer.id;
      } else {
        warnings.add('invalid_officer_suggestion_ignored');
      }
    }

    final resultBody = await session.db.transaction((tx) async {
      final effectiveSeverity = PriorityService.resolveEffectiveSeverity(
        reportedSeverity: complaint.reportedSeverity,
        verifiedSeverity: complaint.verifiedSeverity,
        aiSuggestedSeverity: suggestedSeverity,
        aiConfidence: confidence,
        lowConfidenceThreshold: config.aiLowConfidenceThreshold,
      );

      final deadlines = await SlaService.computeDeadlines(
        session,
        cityId: complaint.cityId,
        departmentId: validatedDepartmentId,
        severity: effectiveSeverity,
        submittedAt: complaint.submittedAt,
        transaction: tx,
      );

      var updated = complaint.copyWith(
        departmentId: validatedDepartmentId,
        aiSuggestedSeverity: suggestedSeverity,
        aiSuggestedDepartmentCode: suggestedDeptCode,
        aiSuggestedCategory: suggestedCategory,
        aiConfidence: confidence,
        aiSummary: aiSummary,
        aiTagsJson: tagsList == null ? null : jsonEncode(tagsList),
        aiSuggestedAction: aiSuggestedAction,
        aiModelMetadata: modelMetadata,
        aiAnalyzedAt: referenceNow,
        needsManualReview: needsManualReview,
        manualReviewReason: manualReasons.isEmpty
            ? null
            : manualReasons.join(' '),
        slaResponseDueAt: deadlines.responseDueAt ?? complaint.slaResponseDueAt,
        slaResolutionDueAt:
            deadlines.resolutionDueAt ?? complaint.slaResolutionDueAt,
        updatedAt: referenceNow,
      );

      updated = await Complaint.db.updateRow(session, updated, transaction: tx);

      // Link duplicate candidates within the SAME city only (never deleting!).
      for (final candidateId in duplicateCandidates) {
        if (candidateId == updated.id) continue;
        final candidate = await Complaint.db.findById(
          session,
          candidateId,
          transaction: tx,
        );
        if (candidate == null || candidate.cityId != updated.cityId) {
          warnings.add('invalid_duplicate_candidate_ignored:$candidateId');
          continue;
        }
        updated = await DuplicateService.linkDuplicate(
          session,
          canonicalComplaint:
              candidate.submittedAt.isBefore(updated.submittedAt)
              ? candidate
              : updated,
          duplicateComplaint:
              candidate.submittedAt.isBefore(updated.submittedAt)
              ? updated
              : candidate,
          linkedByUserIdentifier: systemActor,
          relationType: DuplicateRelationType.suspected,
          similarityScore: confidence,
          notes: 'Flagged by AI analysis workflow ($eventId).',
          transaction: tx,
        );
      }

      // Reload latest row so we keep canonical/duplicate fields consistent.
      updated = (await Complaint.db.findById(
        session,
        complaintId,
        transaction: tx,
      ))!;

      updated = await DuplicateService.recalculateGroupPriority(
        session,
        canonicalComplaint: updated,
        now: referenceNow,
        transaction: tx,
      );

      // Assign officer safely only when department is validated and unassigned.
      if (autoAssignRequested &&
          updated.assignedOfficerId == null &&
          updated.departmentId != null &&
          !needsManualReview) {
        if (validatedOfficerId != null) {
          updated = await AssignmentService.assignSpecificOfficer(
            session,
            complaint: updated,
            officerId: validatedOfficerId,
            assignedByUserIdentifier: systemActor,
            reason: 'AI analysis workflow recommended eligible officer.',
            isManualOverride: false,
            transaction: tx,
          );
        } else {
          updated = await AssignmentService.autoAssign(
            session,
            complaint: updated,
            assignedByUserIdentifier: systemActor,
            reason:
                'Automatic assignment triggered after validated AI analysis.',
            transaction: tx,
          );
        }
      }

      await AuditService.record(
        session,
        actorUserIdentifier: systemActor,
        action: 'integration.n8n.complaint_analysis',
        entityType: 'complaint',
        entityId: updated.id.toString(),
        cityId: updated.cityId,
        departmentId: updated.departmentId,
        details: <String, dynamic>{
          'eventId': eventId,
          'suggestedSeverity': suggestedSeverity?.name,
          'confidence': confidence,
          'needsManualReview': needsManualReview,
          'validatedDepartmentId': updated.departmentId,
          'assignedOfficerId': updated.assignedOfficerId,
          'priorityScore': updated.priorityScore,
          'warnings': warnings,
        },
        transaction: tx,
      );

      await OutboxService.enqueue(
        session,
        eventType: OutboxService.complaintAnalysisCompleted,
        aggregateType: 'complaint',
        aggregateId: updated.id.toString(),
        data: OutboxService.complaintEventData(
          updated,
          extra: <String, dynamic>{
            'needsManualReview': needsManualReview,
            'aiConfidence': confidence,
            'warnings': warnings,
          },
        ),
        transaction: tx,
      );

      final responseMap = <String, dynamic>{
        'status': 'processed',
        'eventId': eventId,
        'complaintId': updated.id,
        'trackingCode': updated.trackingCode,
        'departmentId': updated.departmentId,
        'assignedOfficerId': updated.assignedOfficerId,
        'priorityScore': updated.priorityScore,
        'needsManualReview': needsManualReview,
        'warnings': warnings,
      };

      await ProcessedIntegrationEvent.db.insertRow(
        session,
        ProcessedIntegrationEvent(
          eventId: eventId,
          route: route,
          payloadHash: payloadHash,
          responseJson: jsonEncode(responseMap),
          processedAt: referenceNow,
        ),
        transaction: tx,
      );

      return responseMap;
    });

    return CallbackHttpResult(statusCode: 200, body: resultBody);
  }

  static Future<CallbackHttpResult> handleAutomationResult(
    Session session, {
    required String eventIdHeader,
    required String rawBody,
    String route = '/api/integrations/n8n/automation-result',
    DateTime? now,
  }) async {
    final eventId = eventIdHeader.trim();
    final payloadHash = CivicCrypto.sha256Hex(rawBody);
    final referenceNow = (now ?? DateTime.now().toUtc()).toUtc();

    final existing = await ProcessedIntegrationEvent.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(eventId),
    );
    if (existing != null) {
      return CallbackHttpResult(
        statusCode: 200,
        body: <String, dynamic>{
          'status': 'already_processed',
          'eventId': eventId,
          'duplicate': true,
          'previousResponse': jsonDecode(existing.responseJson),
        },
      );
    }

    final Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(rawBody);
      if (decoded is! Map<String, dynamic>) {
        return const CallbackHttpResult(
          statusCode: 400,
          body: <String, dynamic>{
            'error': 'invalid_payload',
            'message': 'JSON body must be an object.',
          },
        );
      }
      payload = decoded;
    } catch (_) {
      return const CallbackHttpResult(
        statusCode: 400,
        body: <String, dynamic>{
          'error': 'invalid_json',
          'message': 'Request body is not valid JSON.',
        },
      );
    }

    final workflowName = _cleanString(payload['workflowName']) ?? 'unknown';
    final status = _cleanString(payload['status']) ?? 'completed';
    final complaintId = _parsePositiveInt(payload['complaintId']);
    final errorMessage = _cleanString(payload['errorMessage']);

    Complaint? complaint;
    if (complaintId != null) {
      complaint = await Complaint.db.findById(session, complaintId);
      if (complaint == null) {
        return CallbackHttpResult(
          statusCode: 404,
          body: <String, dynamic>{
            'error': 'complaint_not_found',
            'message': 'Complaint #$complaintId was not found.',
          },
        );
      }
    }

    final responseMap = await session.db.transaction((tx) async {
      await AuditService.record(
        session,
        actorUserIdentifier: systemActor,
        action: 'integration.n8n.automation_result',
        entityType: complaint != null ? 'complaint' : 'automation',
        entityId: complaint != null ? complaint.id.toString() : workflowName,
        cityId: complaint?.cityId,
        departmentId: complaint?.departmentId,
        reason: errorMessage,
        details: <String, dynamic>{
          'eventId': eventId,
          'workflowName': workflowName,
          'status': status,
          'metadata': payload['metadata'],
        },
        transaction: tx,
      );

      final result = <String, dynamic>{
        'status': 'recorded',
        'eventId': eventId,
        'workflowName': workflowName,
        'automationStatus': status,
        'complaintId': complaint?.id,
      };

      await ProcessedIntegrationEvent.db.insertRow(
        session,
        ProcessedIntegrationEvent(
          eventId: eventId,
          route: route,
          payloadHash: payloadHash,
          responseJson: jsonEncode(result),
          processedAt: referenceNow,
        ),
        transaction: tx,
      );

      return result;
    });

    return CallbackHttpResult(statusCode: 200, body: responseMap);
  }

  static SeverityLevel? _parseSeverity(dynamic value) {
    if (value == null) return null;
    final normalized = value.toString().trim().toLowerCase();
    if (normalized == 'medium') return SeverityLevel.moderate;
    for (final level in SeverityLevel.values) {
      if (level.name.toLowerCase() == normalized) return level;
    }
    return null;
  }

  static String? _cleanString(dynamic value) {
    if (value == null) return null;
    final trimmed = value.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static int? _parsePositiveInt(dynamic value) {
    if (value == null) return null;
    final parsed = value is int ? value : int.tryParse(value.toString());
    return (parsed != null && parsed > 0) ? parsed : null;
  }
}
