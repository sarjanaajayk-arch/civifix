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
import 'package:civicfix_server/src/generated/cities/city.dart' as _isl9zsdc;
import 'package:civicfix_server/src/generated/civic_role.dart' as _i1h3k0k9;
import 'package:civicfix_server/src/generated/complaint_status.dart'
    as _i09zc21d;
import 'package:civicfix_server/src/generated/departments/department.dart'
    as _i3e2vwvb;
import 'package:civicfix_server/src/generated/dto/create_complaint_request.dart'
    as _i5mfzl52;
import 'package:civicfix_server/src/generated/dto/nearby_complaint_filter.dart'
    as _inbyuyj0;
import 'package:civicfix_server/src/generated/duplicate_relation_type.dart'
    as _isr09h6t;
import 'package:civicfix_server/src/generated/future_calls.dart' as _i6v4v38i;
import 'package:civicfix_server/src/generated/outbox_delivery_status.dart'
    as _ik8xkj8u;
import 'package:civicfix_server/src/generated/severity_level.dart' as _iuv8k6k6;
import 'package:civicfix_server/src/generated/wards/ward.dart' as _i2lvy3xg;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/admin_endpoint.dart' as _i5t1w2d2;
import '../endpoints/complaint_endpoint.dart' as _ikkv7sdc;
import '../endpoints/department_endpoint.dart' as _il7z9g4u;
import '../endpoints/notification_endpoint.dart' as _ihb11yhk;
import '../endpoints/officer_endpoint.dart' as _il6jp61o;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'admin': _i5t1w2d2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'complaint': _ikkv7sdc.ComplaintEndpoint()
        ..initialize(
          server,
          'complaint',
          null,
        ),
      'department': _il7z9g4u.DepartmentEndpoint()
        ..initialize(
          server,
          'department',
          null,
        ),
      'notification': _ihb11yhk.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'officer': _il6jp61o.OfficerEndpoint()
        ..initialize(
          server,
          'officer',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getPlatformDashboard': _is.MethodConnector(
          name: 'getPlatformDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getPlatformDashboard(session),
        ),
        'getCityDashboard': _is.MethodConnector(
          name: 'getCityDashboard',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getCityDashboard(
                    session,
                    params['cityId'],
                  ),
        ),
        'listCities': _is.MethodConnector(
          name: 'listCities',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listCities(session),
        ),
        'createCity': _is.MethodConnector(
          name: 'createCity',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'state': _is.ParameterDescription(
              name: 'state',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'countryCode': _is.ParameterDescription(
              name: 'countryCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).createCity(
                    session,
                    name: params['name'],
                    code: params['code'],
                    state: params['state'],
                    countryCode: params['countryCode'],
                    timezone: params['timezone'],
                  ),
        ),
        'updateCity': _is.MethodConnector(
          name: 'updateCity',
          params: {
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<_isl9zsdc.City>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).updateCity(
                    session,
                    params['city'],
                  ),
        ),
        'listDepartments': _is.MethodConnector(
          name: 'listDepartments',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listDepartments(
                    session,
                    params['cityId'],
                  ),
        ),
        'createDepartment': _is.MethodConnector(
          name: 'createDepartment',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .createDepartment(
                    session,
                    cityId: params['cityId'],
                    name: params['name'],
                    code: params['code'],
                    description: params['description'],
                  ),
        ),
        'updateDepartment': _is.MethodConnector(
          name: 'updateDepartment',
          params: {
            'department': _is.ParameterDescription(
              name: 'department',
              type: _is.getType<_i3e2vwvb.Department>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .updateDepartment(
                    session,
                    params['department'],
                  ),
        ),
        'listWards': _is.MethodConnector(
          name: 'listWards',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).listWards(
                    session,
                    params['cityId'],
                  ),
        ),
        'createWard': _is.MethodConnector(
          name: 'createWard',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'circleName': _is.ParameterDescription(
              name: 'circleName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'centerLatitude': _is.ParameterDescription(
              name: 'centerLatitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'centerLongitude': _is.ParameterDescription(
              name: 'centerLongitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'boundaryGeoJson': _is.ParameterDescription(
              name: 'boundaryGeoJson',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).createWard(
                    session,
                    cityId: params['cityId'],
                    name: params['name'],
                    code: params['code'],
                    circleName: params['circleName'],
                    centerLatitude: params['centerLatitude'],
                    centerLongitude: params['centerLongitude'],
                    boundaryGeoJson: params['boundaryGeoJson'],
                  ),
        ),
        'updateWard': _is.MethodConnector(
          name: 'updateWard',
          params: {
            'ward': _is.ParameterDescription(
              name: 'ward',
              type: _is.getType<_i2lvy3xg.Ward>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).updateWard(
                    session,
                    params['ward'],
                  ),
        ),
        'updateUserRole': _is.MethodConnector(
          name: 'updateUserRole',
          params: {
            'userProfileId': _is.ParameterDescription(
              name: 'userProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newRole': _is.ParameterDescription(
              name: 'newRole',
              type: _is.getType<_i1h3k0k9.CivicRole>(),
              nullable: false,
            ),
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'wardId': _is.ParameterDescription(
              name: 'wardId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .updateUserRole(
                    session,
                    userProfileId: params['userProfileId'],
                    newRole: params['newRole'],
                    cityId: params['cityId'],
                    departmentId: params['departmentId'],
                    wardId: params['wardId'],
                    reason: params['reason'],
                  ),
        ),
        'upsertOfficer': _is.MethodConnector(
          name: 'upsertOfficer',
          params: {
            'userProfileId': _is.ParameterDescription(
              name: 'userProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'designation': _is.ParameterDescription(
              name: 'designation',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'maxActiveComplaints': _is.ParameterDescription(
              name: 'maxActiveComplaints',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isAvailable': _is.ParameterDescription(
              name: 'isAvailable',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).upsertOfficer(
                    session,
                    userProfileId: params['userProfileId'],
                    cityId: params['cityId'],
                    departmentId: params['departmentId'],
                    designation: params['designation'],
                    maxActiveComplaints: params['maxActiveComplaints'],
                    isAvailable: params['isAvailable'],
                    isActive: params['isActive'],
                  ),
        ),
        'setOfficerWardCoverage': _is.MethodConnector(
          name: 'setOfficerWardCoverage',
          params: {
            'officerId': _is.ParameterDescription(
              name: 'officerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'wardIds': _is.ParameterDescription(
              name: 'wardIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
            'primaryWardId': _is.ParameterDescription(
              name: 'primaryWardId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .setOfficerWardCoverage(
                    session,
                    officerId: params['officerId'],
                    wardIds: params['wardIds'],
                    primaryWardId: params['primaryWardId'],
                  ),
        ),
        'listOfficers': _is.MethodConnector(
          name: 'listOfficers',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).listOfficers(
                    session,
                    cityId: params['cityId'],
                    departmentId: params['departmentId'],
                  ),
        ),
        'upsertSlaPolicy': _is.MethodConnector(
          name: 'upsertSlaPolicy',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<_iuv8k6k6.SeverityLevel>(),
              nullable: false,
            ),
            'responseTargetMinutes': _is.ParameterDescription(
              name: 'responseTargetMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'resolutionTargetMinutes': _is.ParameterDescription(
              name: 'resolutionTargetMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'warningThresholdPercent': _is.ParameterDescription(
              name: 'warningThresholdPercent',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .upsertSlaPolicy(
                    session,
                    cityId: params['cityId'],
                    departmentId: params['departmentId'],
                    severity: params['severity'],
                    responseTargetMinutes: params['responseTargetMinutes'],
                    resolutionTargetMinutes: params['resolutionTargetMinutes'],
                    warningThresholdPercent: params['warningThresholdPercent'],
                    isActive: params['isActive'],
                  ),
        ),
        'listSlaPolicies': _is.MethodConnector(
          name: 'listSlaPolicies',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listSlaPolicies(
                    session,
                    cityId: params['cityId'],
                    departmentId: params['departmentId'],
                  ),
        ),
        'viewAuditLogs': _is.MethodConnector(
          name: 'viewAuditLogs',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'entityType': _is.ParameterDescription(
              name: 'entityType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'entityId': _is.ParameterDescription(
              name: 'entityId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).viewAuditLogs(
                    session,
                    cityId: params['cityId'],
                    departmentId: params['departmentId'],
                    entityType: params['entityType'],
                    entityId: params['entityId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'listOutboxEvents': _is.MethodConnector(
          name: 'listOutboxEvents',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ik8xkj8u.OutboxDeliveryStatus?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listOutboxEvents(
                    session,
                    status: params['status'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'retryFailedAutomationEvents': _is.MethodConnector(
          name: 'retryFailedAutomationEvents',
          params: {
            'eventIds': _is.ParameterDescription(
              name: 'eventIds',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'dispatchNow': _is.ParameterDescription(
              name: 'dispatchNow',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .retryFailedAutomationEvents(
                    session,
                    eventIds: params['eventIds'],
                    dispatchNow: params['dispatchNow'],
                  ),
        ),
        'runSlaMonitor': _is.MethodConnector(
          name: 'runSlaMonitor',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).runSlaMonitor(
                    session,
                    cityId: params['cityId'],
                  ),
        ),
        'seedHyderabadDemoData': _is.MethodConnector(
          name: 'seedHyderabadDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .seedHyderabadDemoData(session),
        ),
      },
    );
    connectors['complaint'] = _is.EndpointConnector(
      name: 'complaint',
      endpoint: endpoints['complaint']!,
      methodConnectors: {
        'listNearbyPublicComplaints': _is.MethodConnector(
          name: 'listNearbyPublicComplaints',
          params: {
            'filter': _is.ParameterDescription(
              name: 'filter',
              type: _is.getType<_inbyuyj0.NearbyComplaintFilter>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .listNearbyPublicComplaints(
                    session,
                    params['filter'],
                  ),
        ),
        'listReferenceCities': _is.MethodConnector(
          name: 'listReferenceCities',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .listReferenceCities(session),
        ),
        'listReferenceDepartments': _is.MethodConnector(
          name: 'listReferenceDepartments',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .listReferenceDepartments(
                    session,
                    params['cityId'],
                  ),
        ),
        'listReferenceWards': _is.MethodConnector(
          name: 'listReferenceWards',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .listReferenceWards(
                    session,
                    params['cityId'],
                  ),
        ),
        'createComplaint': _is.MethodConnector(
          name: 'createComplaint',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i5mfzl52.CreateComplaintRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .createComplaint(
                    session,
                    params['request'],
                  ),
        ),
        'getMyComplaints': _is.MethodConnector(
          name: 'getMyComplaints',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i09zc21d.ComplaintStatus?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .getMyComplaints(
                    session,
                    status: params['status'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getComplaintDetails': _is.MethodConnector(
          name: 'getComplaintDetails',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .getComplaintDetails(
                    session,
                    params['complaintId'],
                  ),
        ),
        'getComplaintByTrackingCode': _is.MethodConnector(
          name: 'getComplaintByTrackingCode',
          params: {
            'trackingCode': _is.ParameterDescription(
              name: 'trackingCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .getComplaintByTrackingCode(
                    session,
                    params['trackingCode'],
                  ),
        ),
        'getComplaintStatusHistory': _is.MethodConnector(
          name: 'getComplaintStatusHistory',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .getComplaintStatusHistory(
                    session,
                    params['complaintId'],
                  ),
        ),
        'submitFeedback': _is.MethodConnector(
          name: 'submitFeedback',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rating': _is.ParameterDescription(
              name: 'rating',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'comments': _is.ParameterDescription(
              name: 'comments',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .submitFeedback(
                    session,
                    complaintId: params['complaintId'],
                    rating: params['rating'],
                    comments: params['comments'],
                  ),
        ),
        'createAttachmentUploadDescription': _is.MethodConnector(
          name: 'createAttachmentUploadDescription',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .createAttachmentUploadDescription(
                    session,
                    complaintId: params['complaintId'],
                    fileName: params['fileName'],
                    contentType: params['contentType'],
                  ),
        ),
        'verifyAttachmentUpload': _is.MethodConnector(
          name: 'verifyAttachmentUpload',
          params: {
            'attachmentId': _is.ParameterDescription(
              name: 'attachmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .verifyAttachmentUpload(
                    session,
                    params['attachmentId'],
                  ),
        ),
        'getAttachmentDownloadUrl': _is.MethodConnector(
          name: 'getAttachmentDownloadUrl',
          params: {
            'attachmentId': _is.ParameterDescription(
              name: 'attachmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['complaint'] as _ikkv7sdc.ComplaintEndpoint)
                  .getAttachmentDownloadUrl(
                    session,
                    params['attachmentId'],
                  ),
        ),
      },
    );
    connectors['department'] = _is.EndpointConnector(
      name: 'department',
      endpoint: endpoints['department']!,
      methodConnectors: {
        'listDepartmentComplaints': _is.MethodConnector(
          name: 'listDepartmentComplaints',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i09zc21d.ComplaintStatus?>(),
              nullable: true,
            ),
            'wardId': _is.ParameterDescription(
              name: 'wardId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'unassignedOnly': _is.ParameterDescription(
              name: 'unassignedOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'manualReviewOnly': _is.ParameterDescription(
              name: 'manualReviewOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .listDepartmentComplaints(
                        session,
                        cityId: params['cityId'],
                        departmentId: params['departmentId'],
                        status: params['status'],
                        wardId: params['wardId'],
                        unassignedOnly: params['unassignedOnly'],
                        manualReviewOnly: params['manualReviewOnly'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getAssignedComplaints': _is.MethodConnector(
          name: 'getAssignedComplaints',
          params: {
            'officerId': _is.ParameterDescription(
              name: 'officerId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .getAssignedComplaints(
                        session,
                        officerId: params['officerId'],
                        cityId: params['cityId'],
                        departmentId: params['departmentId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getDepartmentDashboard': _is.MethodConnector(
          name: 'getDepartmentDashboard',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .getDepartmentDashboard(
                        session,
                        cityId: params['cityId'],
                        departmentId: params['departmentId'],
                      ),
        ),
        'listDepartmentOfficers': _is.MethodConnector(
          name: 'listDepartmentOfficers',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .listDepartmentOfficers(
                        session,
                        cityId: params['cityId'],
                        departmentId: params['departmentId'],
                      ),
        ),
        'acceptComplaint': _is.MethodConnector(
          name: 'acceptComplaint',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'autoAssignOfficer': _is.ParameterDescription(
              name: 'autoAssignOfficer',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .acceptComplaint(
                        session,
                        complaintId: params['complaintId'],
                        notes: params['notes'],
                        autoAssignOfficer: params['autoAssignOfficer'],
                      ),
        ),
        'scheduleComplaint': _is.MethodConnector(
          name: 'scheduleComplaint',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'scheduledAt': _is.ParameterDescription(
              name: 'scheduledAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'officerId': _is.ParameterDescription(
              name: 'officerId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .scheduleComplaint(
                        session,
                        complaintId: params['complaintId'],
                        scheduledAt: params['scheduledAt'],
                        officerId: params['officerId'],
                        notes: params['notes'],
                      ),
        ),
        'startComplaintWork': _is.MethodConnector(
          name: 'startComplaintWork',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .startComplaintWork(
                        session,
                        complaintId: params['complaintId'],
                        notes: params['notes'],
                      ),
        ),
        'resolveComplaint': _is.MethodConnector(
          name: 'resolveComplaint',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'resolutionNotes': _is.ParameterDescription(
              name: 'resolutionNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .resolveComplaint(
                        session,
                        complaintId: params['complaintId'],
                        resolutionNotes: params['resolutionNotes'],
                        notes: params['notes'],
                      ),
        ),
        'rejectComplaint': _is.MethodConnector(
          name: 'rejectComplaint',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .rejectComplaint(
                        session,
                        complaintId: params['complaintId'],
                        reason: params['reason'],
                        notes: params['notes'],
                      ),
        ),
        'reassignComplaint': _is.MethodConnector(
          name: 'reassignComplaint',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newOfficerId': _is.ParameterDescription(
              name: 'newOfficerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'manualOverride': _is.ParameterDescription(
              name: 'manualOverride',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .reassignComplaint(
                        session,
                        complaintId: params['complaintId'],
                        newOfficerId: params['newOfficerId'],
                        reason: params['reason'],
                        manualOverride: params['manualOverride'],
                      ),
        ),
        'overrideComplaintSeverity': _is.MethodConnector(
          name: 'overrideComplaintSeverity',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'verifiedSeverity': _is.ParameterDescription(
              name: 'verifiedSeverity',
              type: _is.getType<_iuv8k6k6.SeverityLevel>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .overrideComplaintSeverity(
                        session,
                        complaintId: params['complaintId'],
                        verifiedSeverity: params['verifiedSeverity'],
                        reason: params['reason'],
                      ),
        ),
        'linkDuplicateComplaint': _is.MethodConnector(
          name: 'linkDuplicateComplaint',
          params: {
            'canonicalComplaintId': _is.ParameterDescription(
              name: 'canonicalComplaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'duplicateComplaintId': _is.ParameterDescription(
              name: 'duplicateComplaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'relationType': _is.ParameterDescription(
              name: 'relationType',
              type: _is.getType<_isr09h6t.DuplicateRelationType>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .linkDuplicateComplaint(
                        session,
                        canonicalComplaintId: params['canonicalComplaintId'],
                        duplicateComplaintId: params['duplicateComplaintId'],
                        relationType: params['relationType'],
                        notes: params['notes'],
                      ),
        ),
        'getSlaAlerts': _is.MethodConnector(
          name: 'getSlaAlerts',
          params: {
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .getSlaAlerts(
                        session,
                        cityId: params['cityId'],
                        departmentId: params['departmentId'],
                      ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'getMyNotifications': _is.MethodConnector(
          name: 'getMyNotifications',
          params: {
            'unreadOnly': _is.ParameterDescription(
              name: 'unreadOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .getMyNotifications(
                        session,
                        unreadOnly: params['unreadOnly'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'markNotificationAsRead': _is.MethodConnector(
          name: 'markNotificationAsRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markNotificationAsRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllNotificationsAsRead': _is.MethodConnector(
          name: 'markAllNotificationsAsRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markAllNotificationsAsRead(session),
        ),
      },
    );
    connectors['officer'] = _is.EndpointConnector(
      name: 'officer',
      endpoint: endpoints['officer']!,
      methodConnectors: {
        'getMyWorkload': _is.MethodConnector(
          name: 'getMyWorkload',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['officer'] as _il6jp61o.OfficerEndpoint)
                  .getMyWorkload(session),
        ),
        'getMyAssignedComplaints': _is.MethodConnector(
          name: 'getMyAssignedComplaints',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i09zc21d.ComplaintStatus?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['officer'] as _il6jp61o.OfficerEndpoint)
                  .getMyAssignedComplaints(
                    session,
                    status: params['status'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'updateWorkProgress': _is.MethodConnector(
          name: 'updateWorkProgress',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<_i09zc21d.ComplaintStatus>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'resolutionNotes': _is.ParameterDescription(
              name: 'resolutionNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['officer'] as _il6jp61o.OfficerEndpoint)
                  .updateWorkProgress(
                    session,
                    complaintId: params['complaintId'],
                    newStatus: params['newStatus'],
                    notes: params['notes'],
                    resolutionNotes: params['resolutionNotes'],
                  ),
        ),
        'createResolutionUploadDescription': _is.MethodConnector(
          name: 'createResolutionUploadDescription',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['officer'] as _il6jp61o.OfficerEndpoint)
                  .createResolutionUploadDescription(
                    session,
                    complaintId: params['complaintId'],
                    fileName: params['fileName'],
                    contentType: params['contentType'],
                  ),
        ),
        'verifyResolutionUpload': _is.MethodConnector(
          name: 'verifyResolutionUpload',
          params: {
            'attachmentId': _is.ParameterDescription(
              name: 'attachmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['officer'] as _il6jp61o.OfficerEndpoint)
                  .verifyResolutionUpload(
                    session,
                    params['attachmentId'],
                  ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'completeMyProfile': _is.MethodConnector(
          name: 'completeMyProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phoneNumber': _is.ParameterDescription(
              name: 'phoneNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'wardId': _is.ParameterDescription(
              name: 'wardId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .completeMyProfile(
                    session,
                    fullName: params['fullName'],
                    phoneNumber: params['phoneNumber'],
                    cityId: params['cityId'],
                    wardId: params['wardId'],
                  ),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'phoneNumber': _is.ParameterDescription(
              name: 'phoneNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'cityId': _is.ParameterDescription(
              name: 'cityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'wardId': _is.ParameterDescription(
              name: 'wardId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateMyProfile(
                    session,
                    fullName: params['fullName'],
                    phoneNumber: params['phoneNumber'],
                    cityId: params['cityId'],
                    wardId: params['wardId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _i6v4v38i.FutureCalls();
  }
}
