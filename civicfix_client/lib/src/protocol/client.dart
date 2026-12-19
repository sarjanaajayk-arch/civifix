/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:civicfix_client/src/protocol/app_notification.dart'
    as _i9yfhlel;
import 'package:civicfix_client/src/protocol/audit_log.dart' as _iprdbvbu;
import 'package:civicfix_client/src/protocol/cities/city.dart' as _iwz860nt;
import 'package:civicfix_client/src/protocol/citizen_feedback.dart'
    as _iishbeeg;
import 'package:civicfix_client/src/protocol/civic_role.dart' as _if5ntox1;
import 'package:civicfix_client/src/protocol/complaint.dart' as _ira1suih;
import 'package:civicfix_client/src/protocol/complaint_attachment.dart'
    as _ium2giri;
import 'package:civicfix_client/src/protocol/complaint_status.dart'
    as _i6as2t6o;
import 'package:civicfix_client/src/protocol/complaint_status_history.dart'
    as _iv4kwv7q;
import 'package:civicfix_client/src/protocol/departments/department.dart'
    as _i8yr1gol;
import 'package:civicfix_client/src/protocol/dto/attachment_upload_request_result.dart'
    as _iwinpbch;
import 'package:civicfix_client/src/protocol/dto/city_dashboard_summary.dart'
    as _irq2xr7g;
import 'package:civicfix_client/src/protocol/dto/complaint_detail_response.dart'
    as _ipa4lueq;
import 'package:civicfix_client/src/protocol/dto/create_complaint_request.dart'
    as _iv6n8bcz;
import 'package:civicfix_client/src/protocol/dto/department_dashboard_summary.dart'
    as _ip74phz4;
import 'package:civicfix_client/src/protocol/dto/nearby_complaint_filter.dart'
    as _ibdd7f1n;
import 'package:civicfix_client/src/protocol/dto/officer_workload_summary.dart'
    as _impokrae;
import 'package:civicfix_client/src/protocol/dto/outbox_dispatch_summary.dart'
    as _irnxn5y6;
import 'package:civicfix_client/src/protocol/dto/platform_dashboard_summary.dart'
    as _i2r26t54;
import 'package:civicfix_client/src/protocol/dto/public_complaint_summary.dart'
    as _inbfml8l;
import 'package:civicfix_client/src/protocol/dto/sla_alert_item.dart'
    as _iyw6emzp;
import 'package:civicfix_client/src/protocol/dto/sla_monitor_summary.dart'
    as _iza01hvz;
import 'package:civicfix_client/src/protocol/duplicate_relation_type.dart'
    as _i1nbecvt;
import 'package:civicfix_client/src/protocol/greetings/greeting.dart'
    as _i6624o1h;
import 'package:civicfix_client/src/protocol/n8n_outbox_event.dart'
    as _ih639dac;
import 'package:civicfix_client/src/protocol/officer.dart' as _i641ncl1;
import 'package:civicfix_client/src/protocol/officer_ward_coverage.dart'
    as _i9j6kqnj;
import 'package:civicfix_client/src/protocol/outbox_delivery_status.dart'
    as _i8hllzys;
import 'package:civicfix_client/src/protocol/severity_level.dart' as _itz0u17j;
import 'package:civicfix_client/src/protocol/sla_policy.dart' as _id0ar50c;
import 'package:civicfix_client/src/protocol/user_profile.dart' as _ibkcahnq;
import 'package:civicfix_client/src/protocol/wards/ward.dart' as _i2ftocqn;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Central super-admin & city administration endpoints.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  _ida.Future<_i2r26t54.PlatformDashboardSummary> getPlatformDashboard() =>
      caller.callServerEndpoint<_i2r26t54.PlatformDashboardSummary>(
        'admin',
        'getPlatformDashboard',
        {},
      );

  _ida.Future<_irq2xr7g.CityDashboardSummary> getCityDashboard(int cityId) =>
      caller.callServerEndpoint<_irq2xr7g.CityDashboardSummary>(
        'admin',
        'getCityDashboard',
        {'cityId': cityId},
      );

  _ida.Future<List<_iwz860nt.City>> listCities() =>
      caller.callServerEndpoint<List<_iwz860nt.City>>(
        'admin',
        'listCities',
        {},
      );

  _ida.Future<_iwz860nt.City> createCity({
    required String name,
    required String code,
    required String state,
    required String countryCode,
    required String timezone,
  }) => caller.callServerEndpoint<_iwz860nt.City>(
    'admin',
    'createCity',
    {
      'name': name,
      'code': code,
      'state': state,
      'countryCode': countryCode,
      'timezone': timezone,
    },
  );

  _ida.Future<_iwz860nt.City> updateCity(_iwz860nt.City city) =>
      caller.callServerEndpoint<_iwz860nt.City>(
        'admin',
        'updateCity',
        {'city': city},
      );

  _ida.Future<List<_i8yr1gol.Department>> listDepartments(int cityId) =>
      caller.callServerEndpoint<List<_i8yr1gol.Department>>(
        'admin',
        'listDepartments',
        {'cityId': cityId},
      );

  _ida.Future<_i8yr1gol.Department> createDepartment({
    required int cityId,
    required String name,
    required String code,
    String? description,
  }) => caller.callServerEndpoint<_i8yr1gol.Department>(
    'admin',
    'createDepartment',
    {
      'cityId': cityId,
      'name': name,
      'code': code,
      'description': description,
    },
  );

  _ida.Future<_i8yr1gol.Department> updateDepartment(
    _i8yr1gol.Department department,
  ) => caller.callServerEndpoint<_i8yr1gol.Department>(
    'admin',
    'updateDepartment',
    {'department': department},
  );

  _ida.Future<List<_i2ftocqn.Ward>> listWards(int cityId) =>
      caller.callServerEndpoint<List<_i2ftocqn.Ward>>(
        'admin',
        'listWards',
        {'cityId': cityId},
      );

  _ida.Future<_i2ftocqn.Ward> createWard({
    required int cityId,
    required String name,
    required String code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
  }) => caller.callServerEndpoint<_i2ftocqn.Ward>(
    'admin',
    'createWard',
    {
      'cityId': cityId,
      'name': name,
      'code': code,
      'circleName': circleName,
      'centerLatitude': centerLatitude,
      'centerLongitude': centerLongitude,
      'boundaryGeoJson': boundaryGeoJson,
    },
  );

  _ida.Future<_i2ftocqn.Ward> updateWard(_i2ftocqn.Ward ward) =>
      caller.callServerEndpoint<_i2ftocqn.Ward>(
        'admin',
        'updateWard',
        {'ward': ward},
      );

  /// Updates a user's RBAC role and jurisdiction scope (superAdmin only).
  _ida.Future<_ibkcahnq.UserProfile> updateUserRole({
    required int userProfileId,
    required _if5ntox1.CivicRole newRole,
    int? cityId,
    int? departmentId,
    int? wardId,
    required String reason,
  }) => caller.callServerEndpoint<_ibkcahnq.UserProfile>(
    'admin',
    'updateUserRole',
    {
      'userProfileId': userProfileId,
      'newRole': newRole,
      'cityId': cityId,
      'departmentId': departmentId,
      'wardId': wardId,
      'reason': reason,
    },
  );

  _ida.Future<_i641ncl1.Officer> upsertOfficer({
    required int userProfileId,
    required int cityId,
    required int departmentId,
    required String designation,
    required int maxActiveComplaints,
    required bool isAvailable,
    required bool isActive,
  }) => caller.callServerEndpoint<_i641ncl1.Officer>(
    'admin',
    'upsertOfficer',
    {
      'userProfileId': userProfileId,
      'cityId': cityId,
      'departmentId': departmentId,
      'designation': designation,
      'maxActiveComplaints': maxActiveComplaints,
      'isAvailable': isAvailable,
      'isActive': isActive,
    },
  );

  _ida.Future<List<_i9j6kqnj.OfficerWardCoverage>> setOfficerWardCoverage({
    required int officerId,
    required List<int> wardIds,
    int? primaryWardId,
  }) => caller.callServerEndpoint<List<_i9j6kqnj.OfficerWardCoverage>>(
    'admin',
    'setOfficerWardCoverage',
    {
      'officerId': officerId,
      'wardIds': wardIds,
      'primaryWardId': primaryWardId,
    },
  );

  _ida.Future<List<_i641ncl1.Officer>> listOfficers({
    int? cityId,
    int? departmentId,
  }) => caller.callServerEndpoint<List<_i641ncl1.Officer>>(
    'admin',
    'listOfficers',
    {
      'cityId': cityId,
      'departmentId': departmentId,
    },
  );

  _ida.Future<_id0ar50c.SlaPolicy> upsertSlaPolicy({
    required int cityId,
    int? departmentId,
    required _itz0u17j.SeverityLevel severity,
    required int responseTargetMinutes,
    required int resolutionTargetMinutes,
    required int warningThresholdPercent,
    required bool isActive,
  }) => caller.callServerEndpoint<_id0ar50c.SlaPolicy>(
    'admin',
    'upsertSlaPolicy',
    {
      'cityId': cityId,
      'departmentId': departmentId,
      'severity': severity,
      'responseTargetMinutes': responseTargetMinutes,
      'resolutionTargetMinutes': resolutionTargetMinutes,
      'warningThresholdPercent': warningThresholdPercent,
      'isActive': isActive,
    },
  );

  _ida.Future<List<_id0ar50c.SlaPolicy>> listSlaPolicies({
    required int cityId,
    int? departmentId,
  }) => caller.callServerEndpoint<List<_id0ar50c.SlaPolicy>>(
    'admin',
    'listSlaPolicies',
    {
      'cityId': cityId,
      'departmentId': departmentId,
    },
  );

  _ida.Future<List<_iprdbvbu.AuditLog>> viewAuditLogs({
    int? cityId,
    int? departmentId,
    String? entityType,
    String? entityId,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_iprdbvbu.AuditLog>>(
    'admin',
    'viewAuditLogs',
    {
      'cityId': cityId,
      'departmentId': departmentId,
      'entityType': entityType,
      'entityId': entityId,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<List<_ih639dac.N8nOutboxEvent>> listOutboxEvents({
    _i8hllzys.OutboxDeliveryStatus? status,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ih639dac.N8nOutboxEvent>>(
    'admin',
    'listOutboxEvents',
    {
      'status': status,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_irnxn5y6.OutboxDispatchSummary> retryFailedAutomationEvents({
    List<String>? eventIds,
    required bool dispatchNow,
  }) => caller.callServerEndpoint<_irnxn5y6.OutboxDispatchSummary>(
    'admin',
    'retryFailedAutomationEvents',
    {
      'eventIds': eventIds,
      'dispatchNow': dispatchNow,
    },
  );

  _ida.Future<_iza01hvz.SlaMonitorSummary> runSlaMonitor({int? cityId}) =>
      caller.callServerEndpoint<_iza01hvz.SlaMonitorSummary>(
        'admin',
        'runSlaMonitor',
        {'cityId': cityId},
      );

  _ida.Future<_iwz860nt.City> seedHyderabadDemoData() =>
      caller.callServerEndpoint<_iwz860nt.City>(
        'admin',
        'seedHyderabadDemoData',
        {},
      );
}

/// Public map queries and authenticated citizen complaint workflows.
/// {@category Endpoint}
class EndpointComplaint extends _isc.EndpointRef {
  EndpointComplaint(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'complaint';

  /// Public OpenStreetMap-compatible nearby complaint search.
  ///
  /// Returns [PublicComplaintSummary] only — never exposes reporter identity,
  /// private attachments, or internal officer details.
  _ida.Future<List<_inbfml8l.PublicComplaintSummary>>
  listNearbyPublicComplaints(_ibdd7f1n.NearbyComplaintFilter filter) =>
      caller.callServerEndpoint<List<_inbfml8l.PublicComplaintSummary>>(
        'complaint',
        'listNearbyPublicComplaints',
        {'filter': filter},
      );

  /// Active cities for Flutter dropdowns/map initialization.
  _ida.Future<List<_iwz860nt.City>> listReferenceCities() =>
      caller.callServerEndpoint<List<_iwz860nt.City>>(
        'complaint',
        'listReferenceCities',
        {},
      );

  /// Active departments for a city.
  _ida.Future<List<_i8yr1gol.Department>> listReferenceDepartments(
    int cityId,
  ) => caller.callServerEndpoint<List<_i8yr1gol.Department>>(
    'complaint',
    'listReferenceDepartments',
    {'cityId': cityId},
  );

  /// Active wards for a city.
  _ida.Future<List<_i2ftocqn.Ward>> listReferenceWards(int cityId) =>
      caller.callServerEndpoint<List<_i2ftocqn.Ward>>(
        'complaint',
        'listReferenceWards',
        {'cityId': cityId},
      );

  /// Creates a new civic complaint for the authenticated citizen.
  _ida.Future<_ira1suih.Complaint> createComplaint(
    _iv6n8bcz.CreateComplaintRequest request,
  ) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'complaint',
    'createComplaint',
    {'request': request},
  );

  /// Returns complaints submitted by the authenticated user.
  _ida.Future<List<_ira1suih.Complaint>> getMyComplaints({
    _i6as2t6o.ComplaintStatus? status,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ira1suih.Complaint>>(
    'complaint',
    'getMyComplaints',
    {
      'status': status,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Returns full authorized complaint detail (owner or authorized staff only).
  _ida.Future<_ipa4lueq.ComplaintDetailResponse> getComplaintDetails(
    int complaintId,
  ) => caller.callServerEndpoint<_ipa4lueq.ComplaintDetailResponse>(
    'complaint',
    'getComplaintDetails',
    {'complaintId': complaintId},
  );

  /// Retrieves complaint detail by tracking code (owner or authorized staff only).
  _ida.Future<_ipa4lueq.ComplaintDetailResponse> getComplaintByTrackingCode(
    String trackingCode,
  ) => caller.callServerEndpoint<_ipa4lueq.ComplaintDetailResponse>(
    'complaint',
    'getComplaintByTrackingCode',
    {'trackingCode': trackingCode},
  );

  /// Returns status history for an authorized complaint.
  _ida.Future<List<_iv4kwv7q.ComplaintStatusHistory>> getComplaintStatusHistory(
    int complaintId,
  ) => caller.callServerEndpoint<List<_iv4kwv7q.ComplaintStatusHistory>>(
    'complaint',
    'getComplaintStatusHistory',
    {'complaintId': complaintId},
  );

  /// Allows the reporting citizen to submit feedback ONLY after resolution.
  _ida.Future<_iishbeeg.CitizenFeedback> submitFeedback({
    required int complaintId,
    required int rating,
    String? comments,
  }) => caller.callServerEndpoint<_iishbeeg.CitizenFeedback>(
    'complaint',
    'submitFeedback',
    {
      'complaintId': complaintId,
      'rating': rating,
      'comments': comments,
    },
  );

  /// Issues a Serverpod private storage upload description for complaint evidence.
  ///
  /// The storage path is always server-derived — client URLs are never trusted.
  _ida.Future<_iwinpbch.AttachmentUploadRequestResult>
  createAttachmentUploadDescription({
    required int complaintId,
    required String fileName,
    required String contentType,
  }) => caller.callServerEndpoint<_iwinpbch.AttachmentUploadRequestResult>(
    'complaint',
    'createAttachmentUploadDescription',
    {
      'complaintId': complaintId,
      'fileName': fileName,
      'contentType': contentType,
    },
  );

  /// Verifies that the client finished uploading a previously issued attachment.
  _ida.Future<_ium2giri.ComplaintAttachment> verifyAttachmentUpload(
    int attachmentId,
  ) => caller.callServerEndpoint<_ium2giri.ComplaintAttachment>(
    'complaint',
    'verifyAttachmentUpload',
    {'attachmentId': attachmentId},
  );

  /// Returns a temporary signed download URL for an authorized private attachment.
  _ida.Future<String> getAttachmentDownloadUrl(int attachmentId) =>
      caller.callServerEndpoint<String>(
        'complaint',
        'getAttachmentDownloadUrl',
        {'attachmentId': attachmentId},
      );
}

/// Department administration and operational workflow endpoints.
/// {@category Endpoint}
class EndpointDepartment extends _isc.EndpointRef {
  EndpointDepartment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'department';

  _ida.Future<List<_ira1suih.Complaint>> listDepartmentComplaints({
    int? cityId,
    int? departmentId,
    _i6as2t6o.ComplaintStatus? status,
    int? wardId,
    required bool unassignedOnly,
    required bool manualReviewOnly,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ira1suih.Complaint>>(
    'department',
    'listDepartmentComplaints',
    {
      'cityId': cityId,
      'departmentId': departmentId,
      'status': status,
      'wardId': wardId,
      'unassignedOnly': unassignedOnly,
      'manualReviewOnly': manualReviewOnly,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<List<_ira1suih.Complaint>> getAssignedComplaints({
    int? officerId,
    int? cityId,
    int? departmentId,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ira1suih.Complaint>>(
    'department',
    'getAssignedComplaints',
    {
      'officerId': officerId,
      'cityId': cityId,
      'departmentId': departmentId,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_ip74phz4.DepartmentDashboardSummary> getDepartmentDashboard({
    int? cityId,
    int? departmentId,
  }) => caller.callServerEndpoint<_ip74phz4.DepartmentDashboardSummary>(
    'department',
    'getDepartmentDashboard',
    {
      'cityId': cityId,
      'departmentId': departmentId,
    },
  );

  _ida.Future<List<_impokrae.OfficerWorkloadSummary>> listDepartmentOfficers({
    int? cityId,
    int? departmentId,
  }) => caller.callServerEndpoint<List<_impokrae.OfficerWorkloadSummary>>(
    'department',
    'listDepartmentOfficers',
    {
      'cityId': cityId,
      'departmentId': departmentId,
    },
  );

  _ida.Future<_ira1suih.Complaint> acceptComplaint({
    required int complaintId,
    String? notes,
    required bool autoAssignOfficer,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'acceptComplaint',
    {
      'complaintId': complaintId,
      'notes': notes,
      'autoAssignOfficer': autoAssignOfficer,
    },
  );

  _ida.Future<_ira1suih.Complaint> scheduleComplaint({
    required int complaintId,
    required DateTime scheduledAt,
    int? officerId,
    String? notes,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'scheduleComplaint',
    {
      'complaintId': complaintId,
      'scheduledAt': scheduledAt,
      'officerId': officerId,
      'notes': notes,
    },
  );

  _ida.Future<_ira1suih.Complaint> startComplaintWork({
    required int complaintId,
    String? notes,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'startComplaintWork',
    {
      'complaintId': complaintId,
      'notes': notes,
    },
  );

  _ida.Future<_ira1suih.Complaint> resolveComplaint({
    required int complaintId,
    String? resolutionNotes,
    String? notes,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'resolveComplaint',
    {
      'complaintId': complaintId,
      'resolutionNotes': resolutionNotes,
      'notes': notes,
    },
  );

  _ida.Future<_ira1suih.Complaint> rejectComplaint({
    required int complaintId,
    required String reason,
    String? notes,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'rejectComplaint',
    {
      'complaintId': complaintId,
      'reason': reason,
      'notes': notes,
    },
  );

  _ida.Future<_ira1suih.Complaint> reassignComplaint({
    required int complaintId,
    required int newOfficerId,
    required String reason,
    required bool manualOverride,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'reassignComplaint',
    {
      'complaintId': complaintId,
      'newOfficerId': newOfficerId,
      'reason': reason,
      'manualOverride': manualOverride,
    },
  );

  /// Human-verified severity override (preserves original reportedSeverity and records audit).
  _ida.Future<_ira1suih.Complaint> overrideComplaintSeverity({
    required int complaintId,
    required _itz0u17j.SeverityLevel verifiedSeverity,
    required String reason,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'overrideComplaintSeverity',
    {
      'complaintId': complaintId,
      'verifiedSeverity': verifiedSeverity,
      'reason': reason,
    },
  );

  _ida.Future<_ira1suih.Complaint> linkDuplicateComplaint({
    required int canonicalComplaintId,
    required int duplicateComplaintId,
    required _i1nbecvt.DuplicateRelationType relationType,
    String? notes,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'department',
    'linkDuplicateComplaint',
    {
      'canonicalComplaintId': canonicalComplaintId,
      'duplicateComplaintId': duplicateComplaintId,
      'relationType': relationType,
      'notes': notes,
    },
  );

  _ida.Future<List<_iyw6emzp.SlaAlertItem>> getSlaAlerts({
    int? cityId,
    int? departmentId,
  }) => caller.callServerEndpoint<List<_iyw6emzp.SlaAlertItem>>(
    'department',
    'getSlaAlerts',
    {
      'cityId': cityId,
      'departmentId': departmentId,
    },
  );
}

/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _ida.Future<List<_i9yfhlel.AppNotification>> getMyNotifications({
    required bool unreadOnly,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_i9yfhlel.AppNotification>>(
    'notification',
    'getMyNotifications',
    {
      'unreadOnly': unreadOnly,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_i9yfhlel.AppNotification> markNotificationAsRead(
    int notificationId,
  ) => caller.callServerEndpoint<_i9yfhlel.AppNotification>(
    'notification',
    'markNotificationAsRead',
    {'notificationId': notificationId},
  );

  _ida.Future<int> markAllNotificationsAsRead() =>
      caller.callServerEndpoint<int>(
        'notification',
        'markAllNotificationsAsRead',
        {},
      );
}

/// Field officer workload, assigned complaints, progress updates, and
/// resolution evidence uploads.
/// {@category Endpoint}
class EndpointOfficer extends _isc.EndpointRef {
  EndpointOfficer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'officer';

  _ida.Future<_impokrae.OfficerWorkloadSummary> getMyWorkload() =>
      caller.callServerEndpoint<_impokrae.OfficerWorkloadSummary>(
        'officer',
        'getMyWorkload',
        {},
      );

  _ida.Future<List<_ira1suih.Complaint>> getMyAssignedComplaints({
    _i6as2t6o.ComplaintStatus? status,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ira1suih.Complaint>>(
    'officer',
    'getMyAssignedComplaints',
    {
      'status': status,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Updates status/progress on a complaint assigned to this officer.
  _ida.Future<_ira1suih.Complaint> updateWorkProgress({
    required int complaintId,
    required _i6as2t6o.ComplaintStatus newStatus,
    String? notes,
    String? resolutionNotes,
  }) => caller.callServerEndpoint<_ira1suih.Complaint>(
    'officer',
    'updateWorkProgress',
    {
      'complaintId': complaintId,
      'newStatus': newStatus,
      'notes': notes,
      'resolutionNotes': resolutionNotes,
    },
  );

  /// Issues a private upload description for resolution evidence.
  _ida.Future<_iwinpbch.AttachmentUploadRequestResult>
  createResolutionUploadDescription({
    required int complaintId,
    required String fileName,
    required String contentType,
  }) => caller.callServerEndpoint<_iwinpbch.AttachmentUploadRequestResult>(
    'officer',
    'createResolutionUploadDescription',
    {
      'complaintId': complaintId,
      'fileName': fileName,
      'contentType': contentType,
    },
  );

  _ida.Future<_ium2giri.ComplaintAttachment> verifyResolutionUpload(
    int attachmentId,
  ) => caller.callServerEndpoint<_ium2giri.ComplaintAttachment>(
    'officer',
    'verifyResolutionUpload',
    {'attachmentId': attachmentId},
  );
}

/// Authenticated profile management.
///
/// Citizens can NEVER self-assign elevated roles, departments, or officer flags.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _ida.Future<_ibkcahnq.UserProfile?> getMyProfile() =>
      caller.callServerEndpoint<_ibkcahnq.UserProfile?>(
        'profile',
        'getMyProfile',
        {},
      );

  /// Creates the caller's initial profile (always `CivicRole.citizen`).
  _ida.Future<_ibkcahnq.UserProfile> completeMyProfile({
    required String fullName,
    String? phoneNumber,
    int? cityId,
    int? wardId,
  }) => caller.callServerEndpoint<_ibkcahnq.UserProfile>(
    'profile',
    'completeMyProfile',
    {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'cityId': cityId,
      'wardId': wardId,
    },
  );

  /// Updates the caller's own mutable personal fields.
  /// Cannot change `role`, `departmentId`, or `isActive`.
  _ida.Future<_ibkcahnq.UserProfile> updateMyProfile({
    String? fullName,
    String? phoneNumber,
    int? cityId,
    int? wardId,
  }) => caller.callServerEndpoint<_ibkcahnq.UserProfile>(
    'profile',
    'updateMyProfile',
    {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'cityId': cityId,
      'wardId': wardId,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i6624o1h.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i6624o1h.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointComplaint complaint = EndpointComplaint(this);

  late final EndpointDepartment department = EndpointDepartment(this);

  late final EndpointNotification notification = EndpointNotification(this);

  late final EndpointOfficer officer = EndpointOfficer(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'complaint': complaint,
    'department': department,
    'notification': notification,
    'officer': officer,
    'profile': profile,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
