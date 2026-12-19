/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:civicfix_client/src/protocol/app_notification.dart'
    as _i9yfhlel;
import 'package:civicfix_client/src/protocol/audit_log.dart' as _iprdbvbu;
import 'package:civicfix_client/src/protocol/cities/city.dart' as _iwz860nt;
import 'package:civicfix_client/src/protocol/complaint.dart' as _ira1suih;
import 'package:civicfix_client/src/protocol/complaint_status_history.dart'
    as _iv4kwv7q;
import 'package:civicfix_client/src/protocol/departments/department.dart'
    as _i8yr1gol;
import 'package:civicfix_client/src/protocol/dto/officer_workload_summary.dart'
    as _impokrae;
import 'package:civicfix_client/src/protocol/dto/public_complaint_summary.dart'
    as _inbfml8l;
import 'package:civicfix_client/src/protocol/dto/sla_alert_item.dart'
    as _iyw6emzp;
import 'package:civicfix_client/src/protocol/n8n_outbox_event.dart'
    as _ih639dac;
import 'package:civicfix_client/src/protocol/officer.dart' as _i641ncl1;
import 'package:civicfix_client/src/protocol/officer_ward_coverage.dart'
    as _i9j6kqnj;
import 'package:civicfix_client/src/protocol/sla_policy.dart' as _id0ar50c;
import 'package:civicfix_client/src/protocol/wards/ward.dart' as _i2ftocqn;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'app_notification.dart' as _ip1vhxmg;
import 'assignment_history.dart' as _ig03zvi7;
import 'audit_log.dart' as _itixckla;
import 'cities/city.dart' as _izw6cnca;
import 'citizen_feedback.dart' as _ilyges5c;
import 'civic_role.dart' as _i5sjqko8;
import 'complaint.dart' as _icywt77n;
import 'complaint_attachment.dart' as _ib3xh45z;
import 'complaint_status.dart' as _is7l8yh9;
import 'complaint_status_history.dart' as _ixig4caz;
import 'departments/department.dart' as _icwocn5q;
import 'dto/attachment_upload_request_result.dart' as _i6gdep89;
import 'dto/city_dashboard_summary.dart' as _ikh69csx;
import 'dto/civic_exception.dart' as _ihovxc4i;
import 'dto/complaint_detail_response.dart' as _iznre8uk;
import 'dto/create_complaint_request.dart' as _iltje620;
import 'dto/department_dashboard_summary.dart' as _idgq8637;
import 'dto/nearby_complaint_filter.dart' as _i0lttflj;
import 'dto/officer_workload_summary.dart' as _i9f0v8r2;
import 'dto/outbox_dispatch_summary.dart' as _i7272fzy;
import 'dto/platform_dashboard_summary.dart' as _ibnsgahf;
import 'dto/priority_breakdown.dart' as _imwupohe;
import 'dto/public_complaint_summary.dart' as _i4kujroi;
import 'dto/sla_alert_item.dart' as _i35257s2;
import 'dto/sla_monitor_summary.dart' as _iw04n82h;
import 'duplicate_group.dart' as _ix9nierf;
import 'duplicate_relation_type.dart' as _iwrf8p75;
import 'duplicate_report_link.dart' as _i2mow7zd;
import 'escalation_level.dart' as _ifa2f6cd;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'n8n_outbox_event.dart' as _imkoym14;
import 'officer.dart' as _i8p143l9;
import 'officer_ward_coverage.dart' as _i07znkcc;
import 'outbox_delivery_status.dart' as _ibyj0o2w;
import 'processed_integration_event.dart' as _i43kkbcc;
import 'severity_level.dart' as _ifqynyy2;
import 'sla_policy.dart' as _il3vc47l;
import 'user_profile.dart' as _ir2mn8w1;
import 'wards/ward.dart' as _ih5tlwie;
export 'app_notification.dart';
export 'assignment_history.dart';
export 'audit_log.dart';
export 'cities/city.dart';
export 'citizen_feedback.dart';
export 'civic_role.dart';
export 'complaint.dart';
export 'complaint_attachment.dart';
export 'complaint_status.dart';
export 'complaint_status_history.dart';
export 'departments/department.dart';
export 'dto/attachment_upload_request_result.dart';
export 'dto/city_dashboard_summary.dart';
export 'dto/civic_exception.dart';
export 'dto/complaint_detail_response.dart';
export 'dto/create_complaint_request.dart';
export 'dto/department_dashboard_summary.dart';
export 'dto/nearby_complaint_filter.dart';
export 'dto/officer_workload_summary.dart';
export 'dto/outbox_dispatch_summary.dart';
export 'dto/platform_dashboard_summary.dart';
export 'dto/priority_breakdown.dart';
export 'dto/public_complaint_summary.dart';
export 'dto/sla_alert_item.dart';
export 'dto/sla_monitor_summary.dart';
export 'duplicate_group.dart';
export 'duplicate_relation_type.dart';
export 'duplicate_report_link.dart';
export 'escalation_level.dart';
export 'greetings/greeting.dart';
export 'n8n_outbox_event.dart';
export 'officer.dart';
export 'officer_ward_coverage.dart';
export 'outbox_delivery_status.dart';
export 'processed_integration_event.dart';
export 'severity_level.dart';
export 'sla_policy.dart';
export 'user_profile.dart';
export 'wards/ward.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ip1vhxmg.AppNotification>,
          _isc.getType<_ig03zvi7.AssignmentHistory>,
          _isc.getType<_itixckla.AuditLog>,
          _isc.getType<_izw6cnca.City>,
          _isc.getType<_ilyges5c.CitizenFeedback>,
          _isc.getType<_i5sjqko8.CivicRole>,
          _isc.getType<_icywt77n.Complaint>,
          _isc.getType<_ib3xh45z.ComplaintAttachment>,
          _isc.getType<_is7l8yh9.ComplaintStatus>,
          _isc.getType<_ixig4caz.ComplaintStatusHistory>,
          _isc.getType<_icwocn5q.Department>,
          _isc.getType<_i6gdep89.AttachmentUploadRequestResult>,
          _isc.getType<_ikh69csx.CityDashboardSummary>,
          _isc.getType<_ihovxc4i.CivicException>,
          _isc.getType<_iznre8uk.ComplaintDetailResponse>,
          _isc.getType<_iltje620.CreateComplaintRequest>,
          _isc.getType<_idgq8637.DepartmentDashboardSummary>,
          _isc.getType<_i0lttflj.NearbyComplaintFilter>,
          _isc.getType<_i9f0v8r2.OfficerWorkloadSummary>,
          _isc.getType<_i7272fzy.OutboxDispatchSummary>,
          _isc.getType<_ibnsgahf.PlatformDashboardSummary>,
          _isc.getType<_imwupohe.PriorityBreakdown>,
          _isc.getType<_i4kujroi.PublicComplaintSummary>,
          _isc.getType<_i35257s2.SlaAlertItem>,
          _isc.getType<_iw04n82h.SlaMonitorSummary>,
          _isc.getType<_ix9nierf.DuplicateGroup>,
          _isc.getType<_iwrf8p75.DuplicateRelationType>,
          _isc.getType<_i2mow7zd.DuplicateReportLink>,
          _isc.getType<_ifa2f6cd.EscalationLevel>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_imkoym14.N8nOutboxEvent>,
          _isc.getType<_i8p143l9.Officer>,
          _isc.getType<_i07znkcc.OfficerWardCoverage>,
          _isc.getType<_ibyj0o2w.OutboxDeliveryStatus>,
          _isc.getType<_i43kkbcc.ProcessedIntegrationEvent>,
          _isc.getType<_ifqynyy2.SeverityLevel>,
          _isc.getType<_il3vc47l.SlaPolicy>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ih5tlwie.Ward>,
          _isc.getType<_ip1vhxmg.AppNotification?>,
          _isc.getType<_ig03zvi7.AssignmentHistory?>,
          _isc.getType<_itixckla.AuditLog?>,
          _isc.getType<_izw6cnca.City?>,
          _isc.getType<_ilyges5c.CitizenFeedback?>,
          _isc.getType<_i5sjqko8.CivicRole?>,
          _isc.getType<_icywt77n.Complaint?>,
          _isc.getType<_ib3xh45z.ComplaintAttachment?>,
          _isc.getType<_is7l8yh9.ComplaintStatus?>,
          _isc.getType<_ixig4caz.ComplaintStatusHistory?>,
          _isc.getType<_icwocn5q.Department?>,
          _isc.getType<_i6gdep89.AttachmentUploadRequestResult?>,
          _isc.getType<_ikh69csx.CityDashboardSummary?>,
          _isc.getType<_ihovxc4i.CivicException?>,
          _isc.getType<_iznre8uk.ComplaintDetailResponse?>,
          _isc.getType<_iltje620.CreateComplaintRequest?>,
          _isc.getType<_idgq8637.DepartmentDashboardSummary?>,
          _isc.getType<_i0lttflj.NearbyComplaintFilter?>,
          _isc.getType<_i9f0v8r2.OfficerWorkloadSummary?>,
          _isc.getType<_i7272fzy.OutboxDispatchSummary?>,
          _isc.getType<_ibnsgahf.PlatformDashboardSummary?>,
          _isc.getType<_imwupohe.PriorityBreakdown?>,
          _isc.getType<_i4kujroi.PublicComplaintSummary?>,
          _isc.getType<_i35257s2.SlaAlertItem?>,
          _isc.getType<_iw04n82h.SlaMonitorSummary?>,
          _isc.getType<_ix9nierf.DuplicateGroup?>,
          _isc.getType<_iwrf8p75.DuplicateRelationType?>,
          _isc.getType<_i2mow7zd.DuplicateReportLink?>,
          _isc.getType<_ifa2f6cd.EscalationLevel?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_imkoym14.N8nOutboxEvent?>,
          _isc.getType<_i8p143l9.Officer?>,
          _isc.getType<_i07znkcc.OfficerWardCoverage?>,
          _isc.getType<_ibyj0o2w.OutboxDeliveryStatus?>,
          _isc.getType<_i43kkbcc.ProcessedIntegrationEvent?>,
          _isc.getType<_ifqynyy2.SeverityLevel?>,
          _isc.getType<_il3vc47l.SlaPolicy?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_ih5tlwie.Ward?>,
          _isc.getType<List<_ixig4caz.ComplaintStatusHistory>>,
          _isc.getType<List<_ib3xh45z.ComplaintAttachment>>,
          _isc.getType<List<_ig03zvi7.AssignmentHistory>>,
          _isc.getType<List<_i9f0v8r2.OfficerWorkloadSummary>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_ikh69csx.CityDashboardSummary>>,
          _isc.getType<List<_iwz860nt.City>>,
          _isc.getType<List<_i8yr1gol.Department>>,
          _isc.getType<List<_i2ftocqn.Ward>>,
          _isc.getType<List<_i9j6kqnj.OfficerWardCoverage>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i641ncl1.Officer>>,
          _isc.getType<List<_id0ar50c.SlaPolicy>>,
          _isc.getType<List<_iprdbvbu.AuditLog>>,
          _isc.getType<List<_ih639dac.N8nOutboxEvent>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_inbfml8l.PublicComplaintSummary>>,
          _isc.getType<List<_ira1suih.Complaint>>,
          _isc.getType<List<_iv4kwv7q.ComplaintStatusHistory>>,
          _isc.getType<List<_impokrae.OfficerWorkloadSummary>>,
          _isc.getType<List<_iyw6emzp.SlaAlertItem>>,
          _isc.getType<List<_i9yfhlel.AppNotification>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AppNotification',
          'AssignmentHistory',
          'AuditLog',
          'City',
          'CitizenFeedback',
          'CivicRole',
          'Complaint',
          'ComplaintAttachment',
          'ComplaintStatus',
          'ComplaintStatusHistory',
          'Department',
          'AttachmentUploadRequestResult',
          'CityDashboardSummary',
          'CivicException',
          'ComplaintDetailResponse',
          'CreateComplaintRequest',
          'DepartmentDashboardSummary',
          'NearbyComplaintFilter',
          'OfficerWorkloadSummary',
          'OutboxDispatchSummary',
          'PlatformDashboardSummary',
          'PriorityBreakdown',
          'PublicComplaintSummary',
          'SlaAlertItem',
          'SlaMonitorSummary',
          'DuplicateGroup',
          'DuplicateRelationType',
          'DuplicateReportLink',
          'EscalationLevel',
          'Greeting',
          'N8nOutboxEvent',
          'Officer',
          'OfficerWardCoverage',
          'OutboxDeliveryStatus',
          'ProcessedIntegrationEvent',
          'SeverityLevel',
          'SlaPolicy',
          'UserProfile',
          'Ward',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ip1vhxmg.AppNotification) {
      return _ip1vhxmg.AppNotification.fromJson(data) as T;
    }
    if (t == _ig03zvi7.AssignmentHistory) {
      return _ig03zvi7.AssignmentHistory.fromJson(data) as T;
    }
    if (t == _itixckla.AuditLog) {
      return _itixckla.AuditLog.fromJson(data) as T;
    }
    if (t == _izw6cnca.City) {
      return _izw6cnca.City.fromJson(data) as T;
    }
    if (t == _ilyges5c.CitizenFeedback) {
      return _ilyges5c.CitizenFeedback.fromJson(data) as T;
    }
    if (t == _i5sjqko8.CivicRole) {
      return _i5sjqko8.CivicRole.fromJson(data) as T;
    }
    if (t == _icywt77n.Complaint) {
      return _icywt77n.Complaint.fromJson(data) as T;
    }
    if (t == _ib3xh45z.ComplaintAttachment) {
      return _ib3xh45z.ComplaintAttachment.fromJson(data) as T;
    }
    if (t == _is7l8yh9.ComplaintStatus) {
      return _is7l8yh9.ComplaintStatus.fromJson(data) as T;
    }
    if (t == _ixig4caz.ComplaintStatusHistory) {
      return _ixig4caz.ComplaintStatusHistory.fromJson(data) as T;
    }
    if (t == _icwocn5q.Department) {
      return _icwocn5q.Department.fromJson(data) as T;
    }
    if (t == _i6gdep89.AttachmentUploadRequestResult) {
      return _i6gdep89.AttachmentUploadRequestResult.fromJson(data) as T;
    }
    if (t == _ikh69csx.CityDashboardSummary) {
      return _ikh69csx.CityDashboardSummary.fromJson(data) as T;
    }
    if (t == _ihovxc4i.CivicException) {
      return _ihovxc4i.CivicException.fromJson(data) as T;
    }
    if (t == _iznre8uk.ComplaintDetailResponse) {
      return _iznre8uk.ComplaintDetailResponse.fromJson(data) as T;
    }
    if (t == _iltje620.CreateComplaintRequest) {
      return _iltje620.CreateComplaintRequest.fromJson(data) as T;
    }
    if (t == _idgq8637.DepartmentDashboardSummary) {
      return _idgq8637.DepartmentDashboardSummary.fromJson(data) as T;
    }
    if (t == _i0lttflj.NearbyComplaintFilter) {
      return _i0lttflj.NearbyComplaintFilter.fromJson(data) as T;
    }
    if (t == _i9f0v8r2.OfficerWorkloadSummary) {
      return _i9f0v8r2.OfficerWorkloadSummary.fromJson(data) as T;
    }
    if (t == _i7272fzy.OutboxDispatchSummary) {
      return _i7272fzy.OutboxDispatchSummary.fromJson(data) as T;
    }
    if (t == _ibnsgahf.PlatformDashboardSummary) {
      return _ibnsgahf.PlatformDashboardSummary.fromJson(data) as T;
    }
    if (t == _imwupohe.PriorityBreakdown) {
      return _imwupohe.PriorityBreakdown.fromJson(data) as T;
    }
    if (t == _i4kujroi.PublicComplaintSummary) {
      return _i4kujroi.PublicComplaintSummary.fromJson(data) as T;
    }
    if (t == _i35257s2.SlaAlertItem) {
      return _i35257s2.SlaAlertItem.fromJson(data) as T;
    }
    if (t == _iw04n82h.SlaMonitorSummary) {
      return _iw04n82h.SlaMonitorSummary.fromJson(data) as T;
    }
    if (t == _ix9nierf.DuplicateGroup) {
      return _ix9nierf.DuplicateGroup.fromJson(data) as T;
    }
    if (t == _iwrf8p75.DuplicateRelationType) {
      return _iwrf8p75.DuplicateRelationType.fromJson(data) as T;
    }
    if (t == _i2mow7zd.DuplicateReportLink) {
      return _i2mow7zd.DuplicateReportLink.fromJson(data) as T;
    }
    if (t == _ifa2f6cd.EscalationLevel) {
      return _ifa2f6cd.EscalationLevel.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _imkoym14.N8nOutboxEvent) {
      return _imkoym14.N8nOutboxEvent.fromJson(data) as T;
    }
    if (t == _i8p143l9.Officer) {
      return _i8p143l9.Officer.fromJson(data) as T;
    }
    if (t == _i07znkcc.OfficerWardCoverage) {
      return _i07znkcc.OfficerWardCoverage.fromJson(data) as T;
    }
    if (t == _ibyj0o2w.OutboxDeliveryStatus) {
      return _ibyj0o2w.OutboxDeliveryStatus.fromJson(data) as T;
    }
    if (t == _i43kkbcc.ProcessedIntegrationEvent) {
      return _i43kkbcc.ProcessedIntegrationEvent.fromJson(data) as T;
    }
    if (t == _ifqynyy2.SeverityLevel) {
      return _ifqynyy2.SeverityLevel.fromJson(data) as T;
    }
    if (t == _il3vc47l.SlaPolicy) {
      return _il3vc47l.SlaPolicy.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _ih5tlwie.Ward) {
      return _ih5tlwie.Ward.fromJson(data) as T;
    }
    if (t == _isc.getType<_ip1vhxmg.AppNotification?>()) {
      return (data != null ? _ip1vhxmg.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig03zvi7.AssignmentHistory?>()) {
      return (data != null ? _ig03zvi7.AssignmentHistory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itixckla.AuditLog?>()) {
      return (data != null ? _itixckla.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw6cnca.City?>()) {
      return (data != null ? _izw6cnca.City.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilyges5c.CitizenFeedback?>()) {
      return (data != null ? _ilyges5c.CitizenFeedback.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5sjqko8.CivicRole?>()) {
      return (data != null ? _i5sjqko8.CivicRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icywt77n.Complaint?>()) {
      return (data != null ? _icywt77n.Complaint.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ib3xh45z.ComplaintAttachment?>()) {
      return (data != null
              ? _ib3xh45z.ComplaintAttachment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_is7l8yh9.ComplaintStatus?>()) {
      return (data != null ? _is7l8yh9.ComplaintStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixig4caz.ComplaintStatusHistory?>()) {
      return (data != null
              ? _ixig4caz.ComplaintStatusHistory.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icwocn5q.Department?>()) {
      return (data != null ? _icwocn5q.Department.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6gdep89.AttachmentUploadRequestResult?>()) {
      return (data != null
              ? _i6gdep89.AttachmentUploadRequestResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikh69csx.CityDashboardSummary?>()) {
      return (data != null
              ? _ikh69csx.CityDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihovxc4i.CivicException?>()) {
      return (data != null ? _ihovxc4i.CivicException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iznre8uk.ComplaintDetailResponse?>()) {
      return (data != null
              ? _iznre8uk.ComplaintDetailResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iltje620.CreateComplaintRequest?>()) {
      return (data != null
              ? _iltje620.CreateComplaintRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idgq8637.DepartmentDashboardSummary?>()) {
      return (data != null
              ? _idgq8637.DepartmentDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0lttflj.NearbyComplaintFilter?>()) {
      return (data != null
              ? _i0lttflj.NearbyComplaintFilter.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9f0v8r2.OfficerWorkloadSummary?>()) {
      return (data != null
              ? _i9f0v8r2.OfficerWorkloadSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7272fzy.OutboxDispatchSummary?>()) {
      return (data != null
              ? _i7272fzy.OutboxDispatchSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibnsgahf.PlatformDashboardSummary?>()) {
      return (data != null
              ? _ibnsgahf.PlatformDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imwupohe.PriorityBreakdown?>()) {
      return (data != null ? _imwupohe.PriorityBreakdown.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4kujroi.PublicComplaintSummary?>()) {
      return (data != null
              ? _i4kujroi.PublicComplaintSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i35257s2.SlaAlertItem?>()) {
      return (data != null ? _i35257s2.SlaAlertItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw04n82h.SlaMonitorSummary?>()) {
      return (data != null ? _iw04n82h.SlaMonitorSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix9nierf.DuplicateGroup?>()) {
      return (data != null ? _ix9nierf.DuplicateGroup.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwrf8p75.DuplicateRelationType?>()) {
      return (data != null
              ? _iwrf8p75.DuplicateRelationType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2mow7zd.DuplicateReportLink?>()) {
      return (data != null
              ? _i2mow7zd.DuplicateReportLink.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifa2f6cd.EscalationLevel?>()) {
      return (data != null ? _ifa2f6cd.EscalationLevel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imkoym14.N8nOutboxEvent?>()) {
      return (data != null ? _imkoym14.N8nOutboxEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8p143l9.Officer?>()) {
      return (data != null ? _i8p143l9.Officer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i07znkcc.OfficerWardCoverage?>()) {
      return (data != null
              ? _i07znkcc.OfficerWardCoverage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibyj0o2w.OutboxDeliveryStatus?>()) {
      return (data != null
              ? _ibyj0o2w.OutboxDeliveryStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i43kkbcc.ProcessedIntegrationEvent?>()) {
      return (data != null
              ? _i43kkbcc.ProcessedIntegrationEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifqynyy2.SeverityLevel?>()) {
      return (data != null ? _ifqynyy2.SeverityLevel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_il3vc47l.SlaPolicy?>()) {
      return (data != null ? _il3vc47l.SlaPolicy.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih5tlwie.Ward?>()) {
      return (data != null ? _ih5tlwie.Ward.fromJson(data) : null) as T;
    }
    if (t == List<_ixig4caz.ComplaintStatusHistory>) {
      return (data as List)
              .map((e) => deserialize<_ixig4caz.ComplaintStatusHistory>(e))
              .toList()
          as T;
    }
    if (t == List<_ib3xh45z.ComplaintAttachment>) {
      return (data as List)
              .map((e) => deserialize<_ib3xh45z.ComplaintAttachment>(e))
              .toList()
          as T;
    }
    if (t == List<_ig03zvi7.AssignmentHistory>) {
      return (data as List)
              .map((e) => deserialize<_ig03zvi7.AssignmentHistory>(e))
              .toList()
          as T;
    }
    if (t == List<_i9f0v8r2.OfficerWorkloadSummary>) {
      return (data as List)
              .map((e) => deserialize<_i9f0v8r2.OfficerWorkloadSummary>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_ikh69csx.CityDashboardSummary>) {
      return (data as List)
              .map((e) => deserialize<_ikh69csx.CityDashboardSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iwz860nt.City>) {
      return (data as List).map((e) => deserialize<_iwz860nt.City>(e)).toList()
          as T;
    }
    if (t == List<_i8yr1gol.Department>) {
      return (data as List)
              .map((e) => deserialize<_i8yr1gol.Department>(e))
              .toList()
          as T;
    }
    if (t == List<_i2ftocqn.Ward>) {
      return (data as List).map((e) => deserialize<_i2ftocqn.Ward>(e)).toList()
          as T;
    }
    if (t == List<_i9j6kqnj.OfficerWardCoverage>) {
      return (data as List)
              .map((e) => deserialize<_i9j6kqnj.OfficerWardCoverage>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i641ncl1.Officer>) {
      return (data as List)
              .map((e) => deserialize<_i641ncl1.Officer>(e))
              .toList()
          as T;
    }
    if (t == List<_id0ar50c.SlaPolicy>) {
      return (data as List)
              .map((e) => deserialize<_id0ar50c.SlaPolicy>(e))
              .toList()
          as T;
    }
    if (t == List<_iprdbvbu.AuditLog>) {
      return (data as List)
              .map((e) => deserialize<_iprdbvbu.AuditLog>(e))
              .toList()
          as T;
    }
    if (t == List<_ih639dac.N8nOutboxEvent>) {
      return (data as List)
              .map((e) => deserialize<_ih639dac.N8nOutboxEvent>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_inbfml8l.PublicComplaintSummary>) {
      return (data as List)
              .map((e) => deserialize<_inbfml8l.PublicComplaintSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ira1suih.Complaint>) {
      return (data as List)
              .map((e) => deserialize<_ira1suih.Complaint>(e))
              .toList()
          as T;
    }
    if (t == List<_iv4kwv7q.ComplaintStatusHistory>) {
      return (data as List)
              .map((e) => deserialize<_iv4kwv7q.ComplaintStatusHistory>(e))
              .toList()
          as T;
    }
    if (t == List<_impokrae.OfficerWorkloadSummary>) {
      return (data as List)
              .map((e) => deserialize<_impokrae.OfficerWorkloadSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iyw6emzp.SlaAlertItem>) {
      return (data as List)
              .map((e) => deserialize<_iyw6emzp.SlaAlertItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i9yfhlel.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i9yfhlel.AppNotification>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ip1vhxmg.AppNotification => 'AppNotification',
      _ig03zvi7.AssignmentHistory => 'AssignmentHistory',
      _itixckla.AuditLog => 'AuditLog',
      _izw6cnca.City => 'City',
      _ilyges5c.CitizenFeedback => 'CitizenFeedback',
      _i5sjqko8.CivicRole => 'CivicRole',
      _icywt77n.Complaint => 'Complaint',
      _ib3xh45z.ComplaintAttachment => 'ComplaintAttachment',
      _is7l8yh9.ComplaintStatus => 'ComplaintStatus',
      _ixig4caz.ComplaintStatusHistory => 'ComplaintStatusHistory',
      _icwocn5q.Department => 'Department',
      _i6gdep89.AttachmentUploadRequestResult =>
        'AttachmentUploadRequestResult',
      _ikh69csx.CityDashboardSummary => 'CityDashboardSummary',
      _ihovxc4i.CivicException => 'CivicException',
      _iznre8uk.ComplaintDetailResponse => 'ComplaintDetailResponse',
      _iltje620.CreateComplaintRequest => 'CreateComplaintRequest',
      _idgq8637.DepartmentDashboardSummary => 'DepartmentDashboardSummary',
      _i0lttflj.NearbyComplaintFilter => 'NearbyComplaintFilter',
      _i9f0v8r2.OfficerWorkloadSummary => 'OfficerWorkloadSummary',
      _i7272fzy.OutboxDispatchSummary => 'OutboxDispatchSummary',
      _ibnsgahf.PlatformDashboardSummary => 'PlatformDashboardSummary',
      _imwupohe.PriorityBreakdown => 'PriorityBreakdown',
      _i4kujroi.PublicComplaintSummary => 'PublicComplaintSummary',
      _i35257s2.SlaAlertItem => 'SlaAlertItem',
      _iw04n82h.SlaMonitorSummary => 'SlaMonitorSummary',
      _ix9nierf.DuplicateGroup => 'DuplicateGroup',
      _iwrf8p75.DuplicateRelationType => 'DuplicateRelationType',
      _i2mow7zd.DuplicateReportLink => 'DuplicateReportLink',
      _ifa2f6cd.EscalationLevel => 'EscalationLevel',
      _izw8z7ou.Greeting => 'Greeting',
      _imkoym14.N8nOutboxEvent => 'N8nOutboxEvent',
      _i8p143l9.Officer => 'Officer',
      _i07znkcc.OfficerWardCoverage => 'OfficerWardCoverage',
      _ibyj0o2w.OutboxDeliveryStatus => 'OutboxDeliveryStatus',
      _i43kkbcc.ProcessedIntegrationEvent => 'ProcessedIntegrationEvent',
      _ifqynyy2.SeverityLevel => 'SeverityLevel',
      _il3vc47l.SlaPolicy => 'SlaPolicy',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ih5tlwie.Ward => 'Ward',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('civicfix.', '');
    }

    switch (data) {
      case _ip1vhxmg.AppNotification():
        return 'AppNotification';
      case _ig03zvi7.AssignmentHistory():
        return 'AssignmentHistory';
      case _itixckla.AuditLog():
        return 'AuditLog';
      case _izw6cnca.City():
        return 'City';
      case _ilyges5c.CitizenFeedback():
        return 'CitizenFeedback';
      case _i5sjqko8.CivicRole():
        return 'CivicRole';
      case _icywt77n.Complaint():
        return 'Complaint';
      case _ib3xh45z.ComplaintAttachment():
        return 'ComplaintAttachment';
      case _is7l8yh9.ComplaintStatus():
        return 'ComplaintStatus';
      case _ixig4caz.ComplaintStatusHistory():
        return 'ComplaintStatusHistory';
      case _icwocn5q.Department():
        return 'Department';
      case _i6gdep89.AttachmentUploadRequestResult():
        return 'AttachmentUploadRequestResult';
      case _ikh69csx.CityDashboardSummary():
        return 'CityDashboardSummary';
      case _ihovxc4i.CivicException():
        return 'CivicException';
      case _iznre8uk.ComplaintDetailResponse():
        return 'ComplaintDetailResponse';
      case _iltje620.CreateComplaintRequest():
        return 'CreateComplaintRequest';
      case _idgq8637.DepartmentDashboardSummary():
        return 'DepartmentDashboardSummary';
      case _i0lttflj.NearbyComplaintFilter():
        return 'NearbyComplaintFilter';
      case _i9f0v8r2.OfficerWorkloadSummary():
        return 'OfficerWorkloadSummary';
      case _i7272fzy.OutboxDispatchSummary():
        return 'OutboxDispatchSummary';
      case _ibnsgahf.PlatformDashboardSummary():
        return 'PlatformDashboardSummary';
      case _imwupohe.PriorityBreakdown():
        return 'PriorityBreakdown';
      case _i4kujroi.PublicComplaintSummary():
        return 'PublicComplaintSummary';
      case _i35257s2.SlaAlertItem():
        return 'SlaAlertItem';
      case _iw04n82h.SlaMonitorSummary():
        return 'SlaMonitorSummary';
      case _ix9nierf.DuplicateGroup():
        return 'DuplicateGroup';
      case _iwrf8p75.DuplicateRelationType():
        return 'DuplicateRelationType';
      case _i2mow7zd.DuplicateReportLink():
        return 'DuplicateReportLink';
      case _ifa2f6cd.EscalationLevel():
        return 'EscalationLevel';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _imkoym14.N8nOutboxEvent():
        return 'N8nOutboxEvent';
      case _i8p143l9.Officer():
        return 'Officer';
      case _i07znkcc.OfficerWardCoverage():
        return 'OfficerWardCoverage';
      case _ibyj0o2w.OutboxDeliveryStatus():
        return 'OutboxDeliveryStatus';
      case _i43kkbcc.ProcessedIntegrationEvent():
        return 'ProcessedIntegrationEvent';
      case _ifqynyy2.SeverityLevel():
        return 'SeverityLevel';
      case _il3vc47l.SlaPolicy():
        return 'SlaPolicy';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _ih5tlwie.Ward():
        return 'Ward';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_ip1vhxmg.AppNotification>(data['data']);
    }
    if (dataClassName == 'AssignmentHistory') {
      return deserialize<_ig03zvi7.AssignmentHistory>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_itixckla.AuditLog>(data['data']);
    }
    if (dataClassName == 'City') {
      return deserialize<_izw6cnca.City>(data['data']);
    }
    if (dataClassName == 'CitizenFeedback') {
      return deserialize<_ilyges5c.CitizenFeedback>(data['data']);
    }
    if (dataClassName == 'CivicRole') {
      return deserialize<_i5sjqko8.CivicRole>(data['data']);
    }
    if (dataClassName == 'Complaint') {
      return deserialize<_icywt77n.Complaint>(data['data']);
    }
    if (dataClassName == 'ComplaintAttachment') {
      return deserialize<_ib3xh45z.ComplaintAttachment>(data['data']);
    }
    if (dataClassName == 'ComplaintStatus') {
      return deserialize<_is7l8yh9.ComplaintStatus>(data['data']);
    }
    if (dataClassName == 'ComplaintStatusHistory') {
      return deserialize<_ixig4caz.ComplaintStatusHistory>(data['data']);
    }
    if (dataClassName == 'Department') {
      return deserialize<_icwocn5q.Department>(data['data']);
    }
    if (dataClassName == 'AttachmentUploadRequestResult') {
      return deserialize<_i6gdep89.AttachmentUploadRequestResult>(data['data']);
    }
    if (dataClassName == 'CityDashboardSummary') {
      return deserialize<_ikh69csx.CityDashboardSummary>(data['data']);
    }
    if (dataClassName == 'CivicException') {
      return deserialize<_ihovxc4i.CivicException>(data['data']);
    }
    if (dataClassName == 'ComplaintDetailResponse') {
      return deserialize<_iznre8uk.ComplaintDetailResponse>(data['data']);
    }
    if (dataClassName == 'CreateComplaintRequest') {
      return deserialize<_iltje620.CreateComplaintRequest>(data['data']);
    }
    if (dataClassName == 'DepartmentDashboardSummary') {
      return deserialize<_idgq8637.DepartmentDashboardSummary>(data['data']);
    }
    if (dataClassName == 'NearbyComplaintFilter') {
      return deserialize<_i0lttflj.NearbyComplaintFilter>(data['data']);
    }
    if (dataClassName == 'OfficerWorkloadSummary') {
      return deserialize<_i9f0v8r2.OfficerWorkloadSummary>(data['data']);
    }
    if (dataClassName == 'OutboxDispatchSummary') {
      return deserialize<_i7272fzy.OutboxDispatchSummary>(data['data']);
    }
    if (dataClassName == 'PlatformDashboardSummary') {
      return deserialize<_ibnsgahf.PlatformDashboardSummary>(data['data']);
    }
    if (dataClassName == 'PriorityBreakdown') {
      return deserialize<_imwupohe.PriorityBreakdown>(data['data']);
    }
    if (dataClassName == 'PublicComplaintSummary') {
      return deserialize<_i4kujroi.PublicComplaintSummary>(data['data']);
    }
    if (dataClassName == 'SlaAlertItem') {
      return deserialize<_i35257s2.SlaAlertItem>(data['data']);
    }
    if (dataClassName == 'SlaMonitorSummary') {
      return deserialize<_iw04n82h.SlaMonitorSummary>(data['data']);
    }
    if (dataClassName == 'DuplicateGroup') {
      return deserialize<_ix9nierf.DuplicateGroup>(data['data']);
    }
    if (dataClassName == 'DuplicateRelationType') {
      return deserialize<_iwrf8p75.DuplicateRelationType>(data['data']);
    }
    if (dataClassName == 'DuplicateReportLink') {
      return deserialize<_i2mow7zd.DuplicateReportLink>(data['data']);
    }
    if (dataClassName == 'EscalationLevel') {
      return deserialize<_ifa2f6cd.EscalationLevel>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'N8nOutboxEvent') {
      return deserialize<_imkoym14.N8nOutboxEvent>(data['data']);
    }
    if (dataClassName == 'Officer') {
      return deserialize<_i8p143l9.Officer>(data['data']);
    }
    if (dataClassName == 'OfficerWardCoverage') {
      return deserialize<_i07znkcc.OfficerWardCoverage>(data['data']);
    }
    if (dataClassName == 'OutboxDeliveryStatus') {
      return deserialize<_ibyj0o2w.OutboxDeliveryStatus>(data['data']);
    }
    if (dataClassName == 'ProcessedIntegrationEvent') {
      return deserialize<_i43kkbcc.ProcessedIntegrationEvent>(data['data']);
    }
    if (dataClassName == 'SeverityLevel') {
      return deserialize<_ifqynyy2.SeverityLevel>(data['data']);
    }
    if (dataClassName == 'SlaPolicy') {
      return deserialize<_il3vc47l.SlaPolicy>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'Ward') {
      return deserialize<_ih5tlwie.Ward>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('civicfix', this);
    _iacc.Protocol().registerHostProtocol('civicfix', this);
  }

  @override
  String getModuleName() => 'civicfix';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
