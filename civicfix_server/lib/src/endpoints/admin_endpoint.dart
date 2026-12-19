import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/audit_service.dart';
import '../services/auth_guard_service.dart';
import '../services/outbox_service.dart';
import '../services/priority_service.dart';
import '../services/seed_service.dart';
import '../services/sla_service.dart';
import '../services/validation_service.dart';

/// Central super-admin & city administration endpoints.
class AdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<PlatformDashboardSummary> getPlatformDashboard(Session session) async {
    await AuthGuardService.requireRoles(session, {CivicRole.superAdmin});

    final cities = await City.db.find(session, orderBy: (t) => t.name);
    final totalDepartments = await Department.db.count(session);
    final totalWards = await Ward.db.count(session);
    final totalOfficers = await Officer.db.count(session);
    final totalComplaints = await Complaint.db.count(session);
    final openComplaints = await Complaint.db.count(
      session,
      where: (t) => t.status.inSet(ValidationService.activeStatuses),
    );
    final resolvedComplaints = await Complaint.db.count(
      session,
      where: (t) => t.status.equals(ComplaintStatus.resolved),
    );
    final now = DateTime.now().toUtc();
    final overdueComplaints = await Complaint.db.count(
      session,
      where: (t) =>
          t.status.inSet(ValidationService.activeStatuses) &
          (t.slaResolutionDueAt <= now),
    );
    final pendingOutbox = await N8nOutboxEvent.db.count(
      session,
      where: (t) => t.deliveryStatus.equals(OutboxDeliveryStatus.pending),
    );
    final failedOutbox = await N8nOutboxEvent.db.count(
      session,
      where: (t) => t.deliveryStatus.equals(OutboxDeliveryStatus.failed),
    );

    final citySummaries = <CityDashboardSummary>[];
    for (final c in cities) {
      citySummaries.add(await _buildCitySummary(session, c, now));
    }

    return PlatformDashboardSummary(
      totalCities: cities.length,
      totalDepartments: totalDepartments,
      totalWards: totalWards,
      totalOfficers: totalOfficers,
      totalComplaints: totalComplaints,
      openComplaints: openComplaints,
      resolvedComplaints: resolvedComplaints,
      overdueComplaints: overdueComplaints,
      pendingOutboxEvents: pendingOutbox,
      failedOutboxEvents: failedOutbox,
      cities: citySummaries,
    );
  }

  Future<CityDashboardSummary> getCityDashboard(
    Session session,
    int cityId,
  ) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    AuthGuardService.ensureCityAccess(actor, cityId);

    final city = await City.db.findById(session, cityId);
    if (city == null) {
      throw CivicException(code: 'not_found', message: 'City not found.');
    }
    return _buildCitySummary(session, city, DateTime.now().toUtc());
  }

  Future<List<City>> listCities(Session session) async {
    await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    return City.db.find(session, orderBy: (t) => t.name);
  }

  Future<City> createCity(
    Session session, {
    required String name,
    required String code,
    required String state,
    required String countryCode,
    String timezone = 'Asia/Kolkata',
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    final city = await City.db.insertRow(
      session,
      City(
        name: ValidationService.requireNonEmpty(
          name,
          field: 'name',
          minLength: 2,
          maxLength: 100,
        ),
        code: ValidationService.requireNonEmpty(
          code,
          field: 'code',
          minLength: 2,
          maxLength: 16,
        ).toUpperCase(),
        state: ValidationService.requireNonEmpty(
          state,
          field: 'state',
          minLength: 2,
          maxLength: 100,
        ),
        countryCode: ValidationService.requireNonEmpty(
          countryCode,
          field: 'countryCode',
          minLength: 2,
          maxLength: 8,
        ).toUpperCase(),
        timezone: ValidationService.requireNonEmpty(
          timezone,
          field: 'timezone',
          minLength: 2,
          maxLength: 64,
        ),
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'city.created',
      entityType: 'city',
      entityId: city.id.toString(),
      cityId: city.id,
    );
    return city;
  }

  Future<City> updateCity(Session session, City city) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    if (city.id == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'city.id is required.',
      );
    }
    final updated = await City.db.updateRow(session, city);
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'city.updated',
      entityType: 'city',
      entityId: updated.id.toString(),
      cityId: updated.id,
    );
    return updated;
  }

  Future<List<Department>> listDepartments(Session session, int cityId) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    AuthGuardService.ensureCityAccess(actor, cityId);
    return Department.db.find(
      session,
      where: (t) => t.cityId.equals(cityId),
      orderBy: (t) => t.name,
    );
  }

  Future<Department> createDepartment(
    Session session, {
    required int cityId,
    required String name,
    required String code,
    String? description,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    final city = await City.db.findById(session, cityId);
    if (city == null) {
      throw CivicException(code: 'invalid_city', message: 'City not found.');
    }
    final dept = await Department.db.insertRow(
      session,
      Department(
        cityId: cityId,
        name: ValidationService.requireNonEmpty(
          name,
          field: 'name',
          minLength: 2,
          maxLength: 120,
        ),
        code: ValidationService.requireNonEmpty(
          code,
          field: 'code',
          minLength: 2,
          maxLength: 24,
        ).toUpperCase(),
        description: description?.trim(),
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'department.created',
      entityType: 'department',
      entityId: dept.id.toString(),
      cityId: cityId,
      departmentId: dept.id,
    );
    return dept;
  }

  Future<Department> updateDepartment(
    Session session,
    Department department,
  ) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    if (department.id == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'department.id is required.',
      );
    }
    final updated = await Department.db.updateRow(session, department);
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'department.updated',
      entityType: 'department',
      entityId: updated.id.toString(),
      cityId: updated.cityId,
      departmentId: updated.id,
    );
    return updated;
  }

  Future<List<Ward>> listWards(Session session, int cityId) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    AuthGuardService.ensureCityAccess(actor, cityId);
    return Ward.db.find(
      session,
      where: (t) => t.cityId.equals(cityId),
      orderBy: (t) => t.name,
    );
  }

  Future<Ward> createWard(
    Session session, {
    required int cityId,
    required String name,
    required String code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    if (centerLatitude != null && centerLongitude != null) {
      ValidationService.validateCoordinates(centerLatitude, centerLongitude);
    }
    final ward = await Ward.db.insertRow(
      session,
      Ward(
        cityId: cityId,
        name: ValidationService.requireNonEmpty(
          name,
          field: 'name',
          minLength: 2,
          maxLength: 120,
        ),
        code: ValidationService.requireNonEmpty(
          code,
          field: 'code',
          minLength: 2,
          maxLength: 32,
        ).toUpperCase(),
        circleName: circleName?.trim(),
        centerLatitude: centerLatitude,
        centerLongitude: centerLongitude,
        boundaryGeoJson: boundaryGeoJson,
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'ward.created',
      entityType: 'ward',
      entityId: ward.id.toString(),
      cityId: cityId,
    );
    return ward;
  }

  Future<Ward> updateWard(Session session, Ward ward) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    if (ward.id == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'ward.id is required.',
      );
    }
    final updated = await Ward.db.updateRow(session, ward);
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'ward.updated',
      entityType: 'ward',
      entityId: updated.id.toString(),
      cityId: updated.cityId,
    );
    return updated;
  }

  /// Updates a user's RBAC role and jurisdiction scope (superAdmin only).
  Future<UserProfile> updateUserRole(
    Session session, {
    required int userProfileId,
    required CivicRole newRole,
    int? cityId,
    int? departmentId,
    int? wardId,
    required String reason,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    final cleanReason = ValidationService.requireNonEmpty(
      reason,
      field: 'reason',
      minLength: 5,
      maxLength: ValidationService.maxReasonLength,
    );
    final target = await UserProfile.db.findById(session, userProfileId);
    if (target == null) {
      throw CivicException(
        code: 'not_found',
        message: 'User profile not found.',
      );
    }
    final updated = await UserProfile.db.updateRow(
      session,
      target.copyWith(
        role: newRole,
        cityId: cityId,
        departmentId: departmentId,
        wardId: wardId,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'user.role_updated',
      entityType: 'user_profile',
      entityId: updated.id.toString(),
      cityId: cityId,
      departmentId: departmentId,
      reason: cleanReason,
      details: <String, dynamic>{
        'previousRole': target.role.name,
        'newRole': newRole.name,
      },
    );
    return updated;
  }

  Future<Officer> upsertOfficer(
    Session session, {
    required int userProfileId,
    required int cityId,
    required int departmentId,
    required String designation,
    int maxActiveComplaints = 10,
    bool isAvailable = true,
    bool isActive = true,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    if (maxActiveComplaints <= 0) {
      throw CivicException(
        code: 'validation_error',
        message: 'maxActiveComplaints must be greater than 0.',
        field: 'maxActiveComplaints',
      );
    }
    final userProfile = await UserProfile.db.findById(session, userProfileId);
    if (userProfile == null) {
      throw CivicException(
        code: 'not_found',
        message: 'User profile not found.',
      );
    }
    final dept = await Department.db.findById(session, departmentId);
    if (dept == null || dept.cityId != cityId) {
      throw CivicException(
        code: 'invalid_department',
        message: 'Department does not belong to the specified city.',
      );
    }

    final now = DateTime.now().toUtc();
    final existing = await Officer.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    final officer = existing == null
        ? await Officer.db.insertRow(
            session,
            Officer(
              userProfileId: userProfileId,
              cityId: cityId,
              departmentId: departmentId,
              designation: ValidationService.requireNonEmpty(
                designation,
                field: 'designation',
                minLength: 2,
                maxLength: 100,
              ),
              maxActiveComplaints: maxActiveComplaints,
              isAvailable: isAvailable,
              isActive: isActive,
              createdAt: now,
              updatedAt: now,
            ),
          )
        : await Officer.db.updateRow(
            session,
            existing.copyWith(
              cityId: cityId,
              departmentId: departmentId,
              designation: ValidationService.requireNonEmpty(
                designation,
                field: 'designation',
                minLength: 2,
                maxLength: 100,
              ),
              maxActiveComplaints: maxActiveComplaints,
              isAvailable: isAvailable,
              isActive: isActive,
              updatedAt: now,
            ),
          );

    if (userProfile.role != CivicRole.officer ||
        userProfile.cityId != cityId ||
        userProfile.departmentId != departmentId) {
      await UserProfile.db.updateRow(
        session,
        userProfile.copyWith(
          role: CivicRole.officer,
          cityId: cityId,
          departmentId: departmentId,
          updatedAt: now,
        ),
      );
    }

    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: existing == null ? 'officer.created' : 'officer.updated',
      entityType: 'officer',
      entityId: officer.id.toString(),
      cityId: cityId,
      departmentId: departmentId,
    );

    return officer;
  }

  Future<List<OfficerWardCoverage>> setOfficerWardCoverage(
    Session session, {
    required int officerId,
    required List<int> wardIds,
    int? primaryWardId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    final officer = await Officer.db.findById(session, officerId);
    if (officer == null) {
      throw CivicException(code: 'not_found', message: 'Officer not found.');
    }

    final uniqueWards = wardIds.toSet();
    for (final wId in uniqueWards) {
      final ward = await Ward.db.findById(session, wId);
      if (ward == null || ward.cityId != officer.cityId) {
        throw CivicException(
          code: 'invalid_ward',
          message:
              'Ward #$wId does not belong to officer city #${officer.cityId}.',
        );
      }
    }

    return session.db.transaction((tx) async {
      await OfficerWardCoverage.db.deleteWhere(
        session,
        where: (t) => t.officerId.equals(officerId),
        transaction: tx,
      );
      final now = DateTime.now().toUtc();
      final inserted = <OfficerWardCoverage>[];
      for (final wId in uniqueWards) {
        inserted.add(
          await OfficerWardCoverage.db.insertRow(
            session,
            OfficerWardCoverage(
              officerId: officerId,
              wardId: wId,
              isPrimary: primaryWardId != null && wId == primaryWardId,
              createdAt: now,
            ),
            transaction: tx,
          ),
        );
      }
      await AuditService.record(
        session,
        actorUserIdentifier: actor.authUserIdentifier,
        action: 'officer.ward_coverage_updated',
        entityType: 'officer',
        entityId: officerId.toString(),
        cityId: officer.cityId,
        departmentId: officer.departmentId,
        details: <String, dynamic>{'wardIds': uniqueWards.toList()},
        transaction: tx,
      );
      return inserted;
    });
  }

  Future<List<Officer>> listOfficers(
    Session session, {
    int? cityId,
    int? departmentId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? cityId
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? departmentId
        : actor.departmentId;
    return Officer.db.find(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (effectiveCityId != null) {
          expr = expr & t.cityId.equals(effectiveCityId);
        }
        if (effectiveDeptId != null) {
          expr = expr & t.departmentId.equals(effectiveDeptId);
        }
        return expr;
      },
    );
  }

  Future<SlaPolicy> upsertSlaPolicy(
    Session session, {
    required int cityId,
    int? departmentId,
    required SeverityLevel severity,
    required int responseTargetMinutes,
    required int resolutionTargetMinutes,
    int warningThresholdPercent = 75,
    bool isActive = true,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    if (actor.role == CivicRole.departmentAdmin) {
      AuthGuardService.ensureDepartmentAccess(
        actor,
        cityId: cityId,
        departmentId: departmentId,
      );
    }
    if (responseTargetMinutes <= 0 || resolutionTargetMinutes <= 0) {
      throw CivicException(
        code: 'validation_error',
        message: 'SLA targets must be positive minutes.',
      );
    }
    if (warningThresholdPercent < 10 || warningThresholdPercent > 99) {
      throw CivicException(
        code: 'validation_error',
        message: 'warningThresholdPercent must be between 10 and 99.',
      );
    }

    final now = DateTime.now().toUtc();
    final existing = await SlaPolicy.db.findFirstRow(
      session,
      where: (t) =>
          t.cityId.equals(cityId) &
          (departmentId == null
              ? t.departmentId.equals(null)
              : t.departmentId.equals(departmentId)) &
          t.severity.equals(severity),
    );

    final policy = existing == null
        ? await SlaPolicy.db.insertRow(
            session,
            SlaPolicy(
              cityId: cityId,
              departmentId: departmentId,
              severity: severity,
              responseTargetMinutes: responseTargetMinutes,
              resolutionTargetMinutes: resolutionTargetMinutes,
              warningThresholdPercent: warningThresholdPercent,
              isActive: isActive,
              createdAt: now,
              updatedAt: now,
            ),
          )
        : await SlaPolicy.db.updateRow(
            session,
            existing.copyWith(
              responseTargetMinutes: responseTargetMinutes,
              resolutionTargetMinutes: resolutionTargetMinutes,
              warningThresholdPercent: warningThresholdPercent,
              isActive: isActive,
              updatedAt: now,
            ),
          );

    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'sla_policy.upserted',
      entityType: 'sla_policy',
      entityId: policy.id.toString(),
      cityId: cityId,
      departmentId: departmentId,
      details: <String, dynamic>{
        'severity': severity.name,
        'responseTargetMinutes': responseTargetMinutes,
        'resolutionTargetMinutes': resolutionTargetMinutes,
      },
    );
    return policy;
  }

  Future<List<SlaPolicy>> listSlaPolicies(
    Session session, {
    required int cityId,
    int? departmentId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    AuthGuardService.ensureCityAccess(actor, cityId);
    return SlaPolicy.db.find(
      session,
      where: (t) {
        final base = t.cityId.equals(cityId);
        return departmentId == null
            ? base
            : (base & t.departmentId.equals(departmentId));
      },
    );
  }

  Future<List<AuditLog>> viewAuditLogs(
    Session session, {
    int? cityId,
    int? departmentId,
    String? entityType,
    String? entityId,
    int limit = 100,
    int offset = 0,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? cityId
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? departmentId
        : actor.departmentId;

    return AuditLog.db.find(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (effectiveCityId != null) {
          expr = expr & t.cityId.equals(effectiveCityId);
        }
        if (effectiveDeptId != null) {
          expr = expr & t.departmentId.equals(effectiveDeptId);
        }
        if (entityType != null) expr = expr & t.entityType.equals(entityType);
        if (entityId != null) expr = expr & t.entityId.equals(entityId);
        return expr;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: ValidationService.clampPaginationLimit(limit),
      offset: ValidationService.clampPaginationOffset(offset),
    );
  }

  Future<List<N8nOutboxEvent>> listOutboxEvents(
    Session session, {
    OutboxDeliveryStatus? status,
    int limit = 100,
    int offset = 0,
  }) async {
    await AuthGuardService.requireRoles(session, {CivicRole.superAdmin});
    return N8nOutboxEvent.db.find(
      session,
      where: status == null ? null : (t) => t.deliveryStatus.equals(status),
      orderBy: (t) => t.createdAt.desc(),
      limit: ValidationService.clampPaginationLimit(limit),
      offset: ValidationService.clampPaginationOffset(offset),
    );
  }

  Future<OutboxDispatchSummary> retryFailedAutomationEvents(
    Session session, {
    List<String>? eventIds,
    bool dispatchNow = true,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    final resetCount = await OutboxService.resetFailedEvents(
      session,
      eventIds: eventIds,
    );
    await AuditService.record(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      action: 'outbox.retry_requested',
      entityType: 'n8n_outbox_event',
      entityId: eventIds?.join(',') ?? 'all_failed',
      details: <String, dynamic>{'resetCount': resetCount},
    );
    if (!dispatchNow) {
      return OutboxDispatchSummary(
        attempted: 0,
        delivered: 0,
        failed: 0,
        skipped: resetCount,
      );
    }
    return OutboxService.dispatchPending(session, limit: 50);
  }

  Future<SlaMonitorSummary> runSlaMonitor(
    Session session, {
    int? cityId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.superAdmin},
    );
    return SlaService.runMonitor(
      session,
      actorUserIdentifier: actor.authUserIdentifier,
      cityId: cityId,
    );
  }

  Future<City> seedHyderabadDemoData(Session session) async {
    await AuthGuardService.requireRoles(session, {CivicRole.superAdmin});
    return SeedService.ensureHyderabadDemoData(session);
  }

  Future<CityDashboardSummary> _buildCitySummary(
    Session session,
    City city,
    DateTime now,
  ) async {
    final cityId = city.id!;
    final deptCount = await Department.db.count(
      session,
      where: (t) => t.cityId.equals(cityId),
    );
    final wardCount = await Ward.db.count(
      session,
      where: (t) => t.cityId.equals(cityId),
    );
    final activeOfficers = await Officer.db.count(
      session,
      where: (t) => t.cityId.equals(cityId) & t.isActive.equals(true),
    );
    final complaints = await Complaint.db.find(
      session,
      where: (t) => t.cityId.equals(cityId),
    );

    var open = 0, resolved = 0, overdue = 0, unassigned = 0, criticalOpen = 0;
    for (final c in complaints) {
      final isActive = ValidationService.isStatusActive(c.status);
      if (isActive) open++;
      if (c.status == ComplaintStatus.resolved) resolved++;
      if (isActive && c.assignedOfficerId == null) unassigned++;
      if (isActive &&
          c.slaResolutionDueAt != null &&
          !now.isBefore(c.slaResolutionDueAt!.toUtc())) {
        overdue++;
      }
      if (isActive) {
        final eff = PriorityService.resolveEffectiveSeverity(
          reportedSeverity: c.reportedSeverity,
          verifiedSeverity: c.verifiedSeverity,
          aiSuggestedSeverity: c.aiSuggestedSeverity,
          aiConfidence: c.aiConfidence,
        );
        if (eff == SeverityLevel.critical) criticalOpen++;
      }
    }

    return CityDashboardSummary(
      cityId: cityId,
      cityName: city.name,
      departmentCount: deptCount,
      wardCount: wardCount,
      activeOfficerCount: activeOfficers,
      totalComplaints: complaints.length,
      openComplaints: open,
      resolvedComplaints: resolved,
      overdueComplaints: overdue,
      unassignedComplaints: unassigned,
      criticalOpenComplaints: criticalOpen,
    );
  }
}
