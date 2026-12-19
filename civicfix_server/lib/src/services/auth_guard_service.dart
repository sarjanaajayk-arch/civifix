import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../generated/protocol.dart';

/// Server-side authentication and role-based access control guard.
///
/// Always derives identity from the Serverpod [Session] — never trusts a role
/// or user ID sent in a client payload.
class AuthGuardService {
  AuthGuardService._();

  static String requireAuthUserIdentifier(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw CivicException(
        code: 'unauthenticated',
        message: 'Authentication is required to access this resource.',
      );
    }
    return authUserId.toString();
  }

  static Future<UserProfile> requireProfile(
    Session session, {
    Transaction? transaction,
  }) async {
    final authUserIdentifier = requireAuthUserIdentifier(session);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserIdentifier.equals(authUserIdentifier),
      transaction: transaction,
    );
    if (profile == null) {
      throw CivicException(
        code: 'profile_required',
        message:
            'Please complete your profile before performing this operation.',
      );
    }
    if (!profile.isActive) {
      throw CivicException(
        code: 'account_inactive',
        message: 'Your CivicFix profile is deactivated.',
      );
    }
    return profile;
  }

  static Future<UserProfile> requireRoles(
    Session session,
    Set<CivicRole> allowedRoles, {
    Transaction? transaction,
  }) async {
    final profile = await requireProfile(session, transaction: transaction);
    if (!allowedRoles.contains(profile.role)) {
      throw CivicException(
        code: 'forbidden',
        message: 'You do not have permission to perform this action.',
      );
    }
    return profile;
  }

  static void ensureCityAccess(UserProfile actor, int cityId) {
    if (actor.role == CivicRole.superAdmin) return;
    if (actor.cityId == null || actor.cityId != cityId) {
      throw CivicException(
        code: 'forbidden_city',
        message: 'You are not authorized to access records for this city.',
      );
    }
  }

  static void ensureDepartmentAccess(
    UserProfile actor, {
    required int cityId,
    required int? departmentId,
  }) {
    if (actor.role == CivicRole.superAdmin) return;
    ensureCityAccess(actor, cityId);
    if (actor.role == CivicRole.departmentAdmin ||
        actor.role == CivicRole.officer) {
      if (actor.departmentId == null ||
          departmentId == null ||
          actor.departmentId != departmentId) {
        throw CivicException(
          code: 'forbidden_department',
          message:
              'You are not authorized to access records for this department.',
        );
      }
    }
  }

  static Future<Officer> requireActiveOfficerForProfile(
    Session session,
    UserProfile profile, {
    Transaction? transaction,
  }) async {
    if (profile.role != CivicRole.officer) {
      throw CivicException(
        code: 'forbidden',
        message: 'Officer role is required.',
      );
    }
    final officer = await Officer.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      transaction: transaction,
    );
    if (officer == null || !officer.isActive) {
      throw CivicException(
        code: 'officer_profile_missing',
        message: 'No active officer record is linked to your profile.',
      );
    }
    return officer;
  }

  /// Checks whether [profile] is permitted to view private complaint details
  /// (attachments, full description, history).
  static Future<bool> isStaffAuthorizedForComplaint(
    Session session, {
    required UserProfile profile,
    required Complaint complaint,
    Transaction? transaction,
  }) async {
    if (profile.role == CivicRole.superAdmin) return true;
    if (profile.role == CivicRole.departmentAdmin) {
      return profile.cityId == complaint.cityId &&
          profile.departmentId != null &&
          profile.departmentId == complaint.departmentId;
    }
    if (profile.role == CivicRole.officer) {
      if (profile.cityId != complaint.cityId ||
          profile.departmentId != complaint.departmentId) {
        return false;
      }
      final officer = await Officer.db.findFirstRow(
        session,
        where: (t) => t.userProfileId.equals(profile.id!),
        transaction: transaction,
      );
      if (officer == null || !officer.isActive) return false;
      if (complaint.assignedOfficerId == officer.id) return true;
      final coverage = await OfficerWardCoverage.db.findFirstRow(
        session,
        where: (t) =>
            t.officerId.equals(officer.id!) & t.wardId.equals(complaint.wardId),
        transaction: transaction,
      );
      return coverage != null;
    }
    return false;
  }
}
