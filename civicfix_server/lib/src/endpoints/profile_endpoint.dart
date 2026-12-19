import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/audit_service.dart';
import '../services/auth_guard_service.dart';
import '../services/validation_service.dart';

/// Authenticated profile management.
///
/// Citizens can NEVER self-assign elevated roles, departments, or officer flags.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<UserProfile?> getMyProfile(Session session) async {
    final authId = AuthGuardService.requireAuthUserIdentifier(session);
    return UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserIdentifier.equals(authId),
    );
  }

  /// Creates the caller's initial profile (always `CivicRole.citizen`).
  Future<UserProfile> completeMyProfile(
    Session session, {
    required String fullName,
    String? phoneNumber,
    int? cityId,
    int? wardId,
  }) async {
    final authId = AuthGuardService.requireAuthUserIdentifier(session);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserIdentifier.equals(authId),
    );
    if (existing != null) {
      return existing;
    }

    final cleanName = ValidationService.requireNonEmpty(
      fullName,
      field: 'fullName',
      minLength: 2,
      maxLength: 120,
    );
    final cleanPhone = phoneNumber?.trim().isEmpty == true
        ? null
        : phoneNumber?.trim();

    if (cityId != null) {
      final city = await City.db.findById(session, cityId);
      if (city == null || !city.isActive) {
        throw CivicException(
          code: 'invalid_city',
          message: 'Selected city does not exist or is inactive.',
          field: 'cityId',
        );
      }
    }
    if (wardId != null) {
      final ward = await Ward.db.findById(session, wardId);
      if (ward == null ||
          !ward.isActive ||
          (cityId != null && ward.cityId != cityId)) {
        throw CivicException(
          code: 'invalid_ward',
          message:
              'Selected ward does not exist or does not belong to the city.',
          field: 'wardId',
        );
      }
    }

    final now = DateTime.now().toUtc();
    final profile = await UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserIdentifier: authId,
        fullName: cleanName,
        phoneNumber: cleanPhone,
        role: CivicRole.citizen, // Never trust role from client payload.
        cityId: cityId,
        departmentId: null,
        wardId: wardId,
        isActive: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await AuditService.record(
      session,
      actorUserIdentifier: authId,
      action: 'profile.created',
      entityType: 'user_profile',
      entityId: profile.id.toString(),
      cityId: profile.cityId,
    );

    return profile;
  }

  /// Updates the caller's own mutable personal fields.
  /// Cannot change `role`, `departmentId`, or `isActive`.
  Future<UserProfile> updateMyProfile(
    Session session, {
    String? fullName,
    String? phoneNumber,
    int? cityId,
    int? wardId,
  }) async {
    final profile = await AuthGuardService.requireProfile(session);
    final updatedName = fullName != null
        ? ValidationService.requireNonEmpty(
            fullName,
            field: 'fullName',
            minLength: 2,
            maxLength: 120,
          )
        : profile.fullName;

    final targetCityId = profile.role == CivicRole.citizen
        ? (cityId ?? profile.cityId)
        : profile.cityId;
    final targetWardId = profile.role == CivicRole.citizen
        ? (wardId ?? profile.wardId)
        : profile.wardId;

    if (targetCityId != null && targetCityId != profile.cityId) {
      final city = await City.db.findById(session, targetCityId);
      if (city == null || !city.isActive) {
        throw CivicException(
          code: 'invalid_city',
          message: 'Selected city does not exist or is inactive.',
          field: 'cityId',
        );
      }
    }
    if (targetWardId != null && targetWardId != profile.wardId) {
      final ward = await Ward.db.findById(session, targetWardId);
      if (ward == null ||
          !ward.isActive ||
          (targetCityId != null && ward.cityId != targetCityId)) {
        throw CivicException(
          code: 'invalid_ward',
          message:
              'Selected ward does not exist or does not belong to the city.',
          field: 'wardId',
        );
      }
    }

    final updated = await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        fullName: updatedName,
        phoneNumber: phoneNumber != null
            ? (phoneNumber.trim().isEmpty ? null : phoneNumber.trim())
            : profile.phoneNumber,
        cityId: targetCityId,
        wardId: targetWardId,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return updated;
  }
}
