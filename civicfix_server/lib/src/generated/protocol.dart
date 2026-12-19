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
import 'package:civicfix_server/src/generated/app_notification.dart'
    as _i9j9tvco;
import 'package:civicfix_server/src/generated/audit_log.dart' as _iuc8s0ti;
import 'package:civicfix_server/src/generated/cities/city.dart' as _isl9zsdc;
import 'package:civicfix_server/src/generated/complaint.dart' as _ir0uq2z6;
import 'package:civicfix_server/src/generated/complaint_status_history.dart'
    as _iyaidfw0;
import 'package:civicfix_server/src/generated/departments/department.dart'
    as _i3e2vwvb;
import 'package:civicfix_server/src/generated/dto/officer_workload_summary.dart'
    as _ix62bp3o;
import 'package:civicfix_server/src/generated/dto/public_complaint_summary.dart'
    as _il8xppvi;
import 'package:civicfix_server/src/generated/dto/sla_alert_item.dart'
    as _i0p2tz7g;
import 'package:civicfix_server/src/generated/n8n_outbox_event.dart'
    as _iw5hbq57;
import 'package:civicfix_server/src/generated/officer.dart' as _i0kmss1b;
import 'package:civicfix_server/src/generated/officer_ward_coverage.dart'
    as _iwom57m5;
import 'package:civicfix_server/src/generated/sla_policy.dart' as _ionxxxk3;
import 'package:civicfix_server/src/generated/wards/ward.dart' as _i2lvy3xg;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ip1vhxmg.AppNotification>,
          _is.getType<_ig03zvi7.AssignmentHistory>,
          _is.getType<_itixckla.AuditLog>,
          _is.getType<_izw6cnca.City>,
          _is.getType<_ilyges5c.CitizenFeedback>,
          _is.getType<_i5sjqko8.CivicRole>,
          _is.getType<_icywt77n.Complaint>,
          _is.getType<_ib3xh45z.ComplaintAttachment>,
          _is.getType<_is7l8yh9.ComplaintStatus>,
          _is.getType<_ixig4caz.ComplaintStatusHistory>,
          _is.getType<_icwocn5q.Department>,
          _is.getType<_i6gdep89.AttachmentUploadRequestResult>,
          _is.getType<_ikh69csx.CityDashboardSummary>,
          _is.getType<_ihovxc4i.CivicException>,
          _is.getType<_iznre8uk.ComplaintDetailResponse>,
          _is.getType<_iltje620.CreateComplaintRequest>,
          _is.getType<_idgq8637.DepartmentDashboardSummary>,
          _is.getType<_i0lttflj.NearbyComplaintFilter>,
          _is.getType<_i9f0v8r2.OfficerWorkloadSummary>,
          _is.getType<_i7272fzy.OutboxDispatchSummary>,
          _is.getType<_ibnsgahf.PlatformDashboardSummary>,
          _is.getType<_imwupohe.PriorityBreakdown>,
          _is.getType<_i4kujroi.PublicComplaintSummary>,
          _is.getType<_i35257s2.SlaAlertItem>,
          _is.getType<_iw04n82h.SlaMonitorSummary>,
          _is.getType<_ix9nierf.DuplicateGroup>,
          _is.getType<_iwrf8p75.DuplicateRelationType>,
          _is.getType<_i2mow7zd.DuplicateReportLink>,
          _is.getType<_ifa2f6cd.EscalationLevel>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_imkoym14.N8nOutboxEvent>,
          _is.getType<_i8p143l9.Officer>,
          _is.getType<_i07znkcc.OfficerWardCoverage>,
          _is.getType<_ibyj0o2w.OutboxDeliveryStatus>,
          _is.getType<_i43kkbcc.ProcessedIntegrationEvent>,
          _is.getType<_ifqynyy2.SeverityLevel>,
          _is.getType<_il3vc47l.SlaPolicy>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_ih5tlwie.Ward>,
          _is.getType<_ip1vhxmg.AppNotification?>,
          _is.getType<_ig03zvi7.AssignmentHistory?>,
          _is.getType<_itixckla.AuditLog?>,
          _is.getType<_izw6cnca.City?>,
          _is.getType<_ilyges5c.CitizenFeedback?>,
          _is.getType<_i5sjqko8.CivicRole?>,
          _is.getType<_icywt77n.Complaint?>,
          _is.getType<_ib3xh45z.ComplaintAttachment?>,
          _is.getType<_is7l8yh9.ComplaintStatus?>,
          _is.getType<_ixig4caz.ComplaintStatusHistory?>,
          _is.getType<_icwocn5q.Department?>,
          _is.getType<_i6gdep89.AttachmentUploadRequestResult?>,
          _is.getType<_ikh69csx.CityDashboardSummary?>,
          _is.getType<_ihovxc4i.CivicException?>,
          _is.getType<_iznre8uk.ComplaintDetailResponse?>,
          _is.getType<_iltje620.CreateComplaintRequest?>,
          _is.getType<_idgq8637.DepartmentDashboardSummary?>,
          _is.getType<_i0lttflj.NearbyComplaintFilter?>,
          _is.getType<_i9f0v8r2.OfficerWorkloadSummary?>,
          _is.getType<_i7272fzy.OutboxDispatchSummary?>,
          _is.getType<_ibnsgahf.PlatformDashboardSummary?>,
          _is.getType<_imwupohe.PriorityBreakdown?>,
          _is.getType<_i4kujroi.PublicComplaintSummary?>,
          _is.getType<_i35257s2.SlaAlertItem?>,
          _is.getType<_iw04n82h.SlaMonitorSummary?>,
          _is.getType<_ix9nierf.DuplicateGroup?>,
          _is.getType<_iwrf8p75.DuplicateRelationType?>,
          _is.getType<_i2mow7zd.DuplicateReportLink?>,
          _is.getType<_ifa2f6cd.EscalationLevel?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_imkoym14.N8nOutboxEvent?>,
          _is.getType<_i8p143l9.Officer?>,
          _is.getType<_i07znkcc.OfficerWardCoverage?>,
          _is.getType<_ibyj0o2w.OutboxDeliveryStatus?>,
          _is.getType<_i43kkbcc.ProcessedIntegrationEvent?>,
          _is.getType<_ifqynyy2.SeverityLevel?>,
          _is.getType<_il3vc47l.SlaPolicy?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<_ih5tlwie.Ward?>,
          _is.getType<List<_ixig4caz.ComplaintStatusHistory>>,
          _is.getType<List<_ib3xh45z.ComplaintAttachment>>,
          _is.getType<List<_ig03zvi7.AssignmentHistory>>,
          _is.getType<List<_i9f0v8r2.OfficerWorkloadSummary>>,
          _is.getType<List<int>>,
          _is.getType<List<_ikh69csx.CityDashboardSummary>>,
          _is.getType<List<_isl9zsdc.City>>,
          _is.getType<List<_i3e2vwvb.Department>>,
          _is.getType<List<_i2lvy3xg.Ward>>,
          _is.getType<List<_iwom57m5.OfficerWardCoverage>>,
          _is.getType<List<int>>,
          _is.getType<List<_i0kmss1b.Officer>>,
          _is.getType<List<_ionxxxk3.SlaPolicy>>,
          _is.getType<List<_iuc8s0ti.AuditLog>>,
          _is.getType<List<_iw5hbq57.N8nOutboxEvent>>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_il8xppvi.PublicComplaintSummary>>,
          _is.getType<List<_ir0uq2z6.Complaint>>,
          _is.getType<List<_iyaidfw0.ComplaintStatusHistory>>,
          _is.getType<List<_ix62bp3o.OfficerWorkloadSummary>>,
          _is.getType<List<_i0p2tz7g.SlaAlertItem>>,
          _is.getType<List<_i9j9tvco.AppNotification>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_notification',
      dartName: 'AppNotification',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'recipientUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'complaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'notificationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_notification_fk_0',
          columns: ['complaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_notification_recipient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientUserIdentifier',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isRead',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'assignment_history',
      dartName: 'AssignmentHistory',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'complaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'previousOfficerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'newOfficerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'assignedByUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isManualOverride',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'assignment_history_fk_0',
          columns: ['complaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assignment_history_fk_1',
          columns: ['previousOfficerId'],
          referenceTable: 'officer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assignment_history_fk_2',
          columns: ['newOfficerId'],
          referenceTable: 'officer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'assignment_history_complaint_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'complaintId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'timestamp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'audit_log',
      dartName: 'AuditLog',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'actorUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entityType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entityId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'detailsJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'audit_log_entity_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entityType',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'audit_log_city_dept_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'citizen_feedback',
      dartName: 'CitizenFeedback',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'complaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'citizenUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rating',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'comments',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'citizen_feedback_fk_0',
          columns: ['complaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'citizen_feedback_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'complaintId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'citizenUserIdentifier',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'city',
      dartName: 'City',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'countryCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'complaint',
      dartName: 'Complaint',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'trackingCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'clientRequestId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reporterUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'wardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'issueCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reportedSeverity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeverityLevel',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedSeverity',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:SeverityLevel?',
        ),
        _isp.ColumnDefinition(
          name: 'aiSuggestedSeverity',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:SeverityLevel?',
        ),
        _isp.ColumnDefinition(
          name: 'aiSuggestedDepartmentCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiSuggestedCategory',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiConfidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'aiSummary',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiTagsJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiSuggestedAction',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiModelMetadata',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiAnalyzedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'needsManualReview',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'manualReviewReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'address',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ComplaintStatus',
          columnDefault: '\'submitted\'',
        ),
        _isp.ColumnDefinition(
          name: 'priorityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'severityBaseScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'independentReportCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'publicImpactScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'waitingTimeScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'assignedOfficerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'duplicateGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isCanonicalReport',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'escalationLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EscalationLevel',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'lastEscalatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'slaResponseDueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'slaResolutionDueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'inProgressAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resolutionNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rejectionReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reassignmentReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_fk_0',
          columns: ['cityId'],
          referenceTable: 'city',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_fk_2',
          columns: ['wardId'],
          referenceTable: 'ward',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_fk_3',
          columns: ['assignedOfficerId'],
          referenceTable: 'officer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_fk_4',
          columns: ['duplicateGroupId'],
          referenceTable: 'duplicate_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'complaint__trackingCode__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'trackingCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_idempotency_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reporterUserIdentifier',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'clientRequestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          nullsDistinct: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_reporter_submitted_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reporterUserIdentifier',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submittedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_city_dept_status_priority_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'priorityScore',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_city_ward_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'wardId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_officer_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignedOfficerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_geo_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_duplicate_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'duplicateGroupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_sla_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slaResolutionDueAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'complaint_attachment',
      dartName: 'ComplaintAttachment',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'complaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'uploadedByUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'storageId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'private\'',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'contentType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'purpose',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'evidence\'',
        ),
        _isp.ColumnDefinition(
          name: 'isVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'sizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_attachment_fk_0',
          columns: ['complaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'complaint_attachment__storagePath__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storagePath',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'complaint_attachment_complaint_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'complaintId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'purpose',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'complaint_status_history',
      dartName: 'ComplaintStatusHistory',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'complaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'previousStatus',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:ComplaintStatus?',
        ),
        _isp.ColumnDefinition(
          name: 'newStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ComplaintStatus',
        ),
        _isp.ColumnDefinition(
          name: 'changedByUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'timestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'complaint_status_history_fk_0',
          columns: ['complaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'status_history_complaint_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'complaintId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'timestamp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'department',
      dartName: 'Department',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'duplicate_group',
      dartName: 'DuplicateGroup',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'wardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'canonicalComplaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'issueCategory',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'duplicate_group_fk_0',
          columns: ['cityId'],
          referenceTable: 'city',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'duplicate_group_fk_1',
          columns: ['wardId'],
          referenceTable: 'ward',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'duplicate_group__groupCode__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'duplicate_group_city_ward_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'wardId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'duplicate_report_link',
      dartName: 'DuplicateReportLink',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'duplicateGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'canonicalComplaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'duplicateComplaintId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'relationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DuplicateRelationType',
        ),
        _isp.ColumnDefinition(
          name: 'similarityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'linkedByUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'duplicate_report_link_fk_0',
          columns: ['duplicateGroupId'],
          referenceTable: 'duplicate_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'duplicate_report_link_fk_1',
          columns: ['canonicalComplaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'duplicate_report_link_fk_2',
          columns: ['duplicateComplaintId'],
          referenceTable: 'complaint',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'duplicate_link_duplicate_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'duplicateComplaintId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'duplicate_link_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'duplicateGroupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'duplicate_link_canonical_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'canonicalComplaintId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'n8n_outbox_event',
      dartName: 'N8nOutboxEvent',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'aggregateType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'aggregateId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OutboxDeliveryStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'maxAttempts',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'deliveredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'lastError',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'n8n_outbox_event__eventId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'n8n_outbox_status_next_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryStatus',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'n8n_outbox_aggregate_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'aggregateType',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'aggregateId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'officer',
      dartName: 'Officer',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'designation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'maxActiveComplaints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '10',
        ),
        _isp.ColumnDefinition(
          name: 'isAvailable',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'lastAssignedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'officer_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'officer_fk_1',
          columns: ['cityId'],
          referenceTable: 'city',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'officer_fk_2',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'officer_user_profile_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'officer_city_dept_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isAvailable',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'officer_ward_coverage',
      dartName: 'OfficerWardCoverage',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'officerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'wardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isPrimary',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'officer_ward_coverage_fk_0',
          columns: ['officerId'],
          referenceTable: 'officer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'officer_ward_coverage_fk_1',
          columns: ['wardId'],
          referenceTable: 'ward',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'officer_ward_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'officerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'wardId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'officer_ward_ward_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'wardId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'processed_integration_event',
      dartName: 'ProcessedIntegrationEvent',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'route',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'responseJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'processedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'processed_integration_event__eventId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'sla_policy',
      dartName: 'SlaPolicy',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeverityLevel',
        ),
        _isp.ColumnDefinition(
          name: 'responseTargetMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'resolutionTargetMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'warningThresholdPercent',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '75',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'sla_policy_fk_0',
          columns: ['cityId'],
          referenceTable: 'city',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'sla_policy_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sla_policy_lookup_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'severity',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'sla_policy_unique_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'severity',
            ),
          ],
          type: 'btree',
          isUnique: true,
          nullsDistinct: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserIdentifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phoneNumber',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CivicRole',
          columnDefault: '\'citizen\'',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'wardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_profile_fk_0',
          columns: ['cityId'],
          referenceTable: 'city',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'user_profile_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'user_profile_fk_2',
          columns: ['wardId'],
          referenceTable: 'ward',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile__authUserIdentifier__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserIdentifier',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_role_city_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'role',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cityId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_dept_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ward',
      dartName: 'Ward',
      schema: 'public',
      module: 'civicfix',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'circleName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'centerLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'centerLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'boundaryGeoJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ip1vhxmg.AppNotification?>()) {
      return (data != null ? _ip1vhxmg.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig03zvi7.AssignmentHistory?>()) {
      return (data != null ? _ig03zvi7.AssignmentHistory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itixckla.AuditLog?>()) {
      return (data != null ? _itixckla.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw6cnca.City?>()) {
      return (data != null ? _izw6cnca.City.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilyges5c.CitizenFeedback?>()) {
      return (data != null ? _ilyges5c.CitizenFeedback.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5sjqko8.CivicRole?>()) {
      return (data != null ? _i5sjqko8.CivicRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icywt77n.Complaint?>()) {
      return (data != null ? _icywt77n.Complaint.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ib3xh45z.ComplaintAttachment?>()) {
      return (data != null
              ? _ib3xh45z.ComplaintAttachment.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_is7l8yh9.ComplaintStatus?>()) {
      return (data != null ? _is7l8yh9.ComplaintStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixig4caz.ComplaintStatusHistory?>()) {
      return (data != null
              ? _ixig4caz.ComplaintStatusHistory.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icwocn5q.Department?>()) {
      return (data != null ? _icwocn5q.Department.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6gdep89.AttachmentUploadRequestResult?>()) {
      return (data != null
              ? _i6gdep89.AttachmentUploadRequestResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikh69csx.CityDashboardSummary?>()) {
      return (data != null
              ? _ikh69csx.CityDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihovxc4i.CivicException?>()) {
      return (data != null ? _ihovxc4i.CivicException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iznre8uk.ComplaintDetailResponse?>()) {
      return (data != null
              ? _iznre8uk.ComplaintDetailResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iltje620.CreateComplaintRequest?>()) {
      return (data != null
              ? _iltje620.CreateComplaintRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idgq8637.DepartmentDashboardSummary?>()) {
      return (data != null
              ? _idgq8637.DepartmentDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0lttflj.NearbyComplaintFilter?>()) {
      return (data != null
              ? _i0lttflj.NearbyComplaintFilter.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9f0v8r2.OfficerWorkloadSummary?>()) {
      return (data != null
              ? _i9f0v8r2.OfficerWorkloadSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7272fzy.OutboxDispatchSummary?>()) {
      return (data != null
              ? _i7272fzy.OutboxDispatchSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibnsgahf.PlatformDashboardSummary?>()) {
      return (data != null
              ? _ibnsgahf.PlatformDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imwupohe.PriorityBreakdown?>()) {
      return (data != null ? _imwupohe.PriorityBreakdown.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4kujroi.PublicComplaintSummary?>()) {
      return (data != null
              ? _i4kujroi.PublicComplaintSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i35257s2.SlaAlertItem?>()) {
      return (data != null ? _i35257s2.SlaAlertItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw04n82h.SlaMonitorSummary?>()) {
      return (data != null ? _iw04n82h.SlaMonitorSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix9nierf.DuplicateGroup?>()) {
      return (data != null ? _ix9nierf.DuplicateGroup.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwrf8p75.DuplicateRelationType?>()) {
      return (data != null
              ? _iwrf8p75.DuplicateRelationType.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2mow7zd.DuplicateReportLink?>()) {
      return (data != null
              ? _i2mow7zd.DuplicateReportLink.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifa2f6cd.EscalationLevel?>()) {
      return (data != null ? _ifa2f6cd.EscalationLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imkoym14.N8nOutboxEvent?>()) {
      return (data != null ? _imkoym14.N8nOutboxEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8p143l9.Officer?>()) {
      return (data != null ? _i8p143l9.Officer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i07znkcc.OfficerWardCoverage?>()) {
      return (data != null
              ? _i07znkcc.OfficerWardCoverage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibyj0o2w.OutboxDeliveryStatus?>()) {
      return (data != null
              ? _ibyj0o2w.OutboxDeliveryStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i43kkbcc.ProcessedIntegrationEvent?>()) {
      return (data != null
              ? _i43kkbcc.ProcessedIntegrationEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifqynyy2.SeverityLevel?>()) {
      return (data != null ? _ifqynyy2.SeverityLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_il3vc47l.SlaPolicy?>()) {
      return (data != null ? _il3vc47l.SlaPolicy.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih5tlwie.Ward?>()) {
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
    if (t == List<_isl9zsdc.City>) {
      return (data as List).map((e) => deserialize<_isl9zsdc.City>(e)).toList()
          as T;
    }
    if (t == List<_i3e2vwvb.Department>) {
      return (data as List)
              .map((e) => deserialize<_i3e2vwvb.Department>(e))
              .toList()
          as T;
    }
    if (t == List<_i2lvy3xg.Ward>) {
      return (data as List).map((e) => deserialize<_i2lvy3xg.Ward>(e)).toList()
          as T;
    }
    if (t == List<_iwom57m5.OfficerWardCoverage>) {
      return (data as List)
              .map((e) => deserialize<_iwom57m5.OfficerWardCoverage>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i0kmss1b.Officer>) {
      return (data as List)
              .map((e) => deserialize<_i0kmss1b.Officer>(e))
              .toList()
          as T;
    }
    if (t == List<_ionxxxk3.SlaPolicy>) {
      return (data as List)
              .map((e) => deserialize<_ionxxxk3.SlaPolicy>(e))
              .toList()
          as T;
    }
    if (t == List<_iuc8s0ti.AuditLog>) {
      return (data as List)
              .map((e) => deserialize<_iuc8s0ti.AuditLog>(e))
              .toList()
          as T;
    }
    if (t == List<_iw5hbq57.N8nOutboxEvent>) {
      return (data as List)
              .map((e) => deserialize<_iw5hbq57.N8nOutboxEvent>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_il8xppvi.PublicComplaintSummary>) {
      return (data as List)
              .map((e) => deserialize<_il8xppvi.PublicComplaintSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ir0uq2z6.Complaint>) {
      return (data as List)
              .map((e) => deserialize<_ir0uq2z6.Complaint>(e))
              .toList()
          as T;
    }
    if (t == List<_iyaidfw0.ComplaintStatusHistory>) {
      return (data as List)
              .map((e) => deserialize<_iyaidfw0.ComplaintStatusHistory>(e))
              .toList()
          as T;
    }
    if (t == List<_ix62bp3o.OfficerWorkloadSummary>) {
      return (data as List)
              .map((e) => deserialize<_ix62bp3o.OfficerWorkloadSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_i0p2tz7g.SlaAlertItem>) {
      return (data as List)
              .map((e) => deserialize<_i0p2tz7g.SlaAlertItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i9j9tvco.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i9j9tvco.AppNotification>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('civicfix', this);
    _iacs.Protocol().registerHostProtocol('civicfix', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ip1vhxmg.AppNotification:
        return _ip1vhxmg.AppNotification.t;
      case _ig03zvi7.AssignmentHistory:
        return _ig03zvi7.AssignmentHistory.t;
      case _itixckla.AuditLog:
        return _itixckla.AuditLog.t;
      case _izw6cnca.City:
        return _izw6cnca.City.t;
      case _ilyges5c.CitizenFeedback:
        return _ilyges5c.CitizenFeedback.t;
      case _icywt77n.Complaint:
        return _icywt77n.Complaint.t;
      case _ib3xh45z.ComplaintAttachment:
        return _ib3xh45z.ComplaintAttachment.t;
      case _ixig4caz.ComplaintStatusHistory:
        return _ixig4caz.ComplaintStatusHistory.t;
      case _icwocn5q.Department:
        return _icwocn5q.Department.t;
      case _ix9nierf.DuplicateGroup:
        return _ix9nierf.DuplicateGroup.t;
      case _i2mow7zd.DuplicateReportLink:
        return _i2mow7zd.DuplicateReportLink.t;
      case _imkoym14.N8nOutboxEvent:
        return _imkoym14.N8nOutboxEvent.t;
      case _i8p143l9.Officer:
        return _i8p143l9.Officer.t;
      case _i07znkcc.OfficerWardCoverage:
        return _i07znkcc.OfficerWardCoverage.t;
      case _i43kkbcc.ProcessedIntegrationEvent:
        return _i43kkbcc.ProcessedIntegrationEvent.t;
      case _il3vc47l.SlaPolicy:
        return _il3vc47l.SlaPolicy.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
      case _ih5tlwie.Ward:
        return _ih5tlwie.Ward.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
