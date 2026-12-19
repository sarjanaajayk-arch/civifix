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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../complaint_status.dart' as _ide3523z;
import '../escalation_level.dart' as _ievjb3js;
import '../severity_level.dart' as _i32jr0v4;

abstract class SlaAlertItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SlaAlertItem._({
    required this.complaintId,
    required this.trackingCode,
    required this.cityId,
    this.departmentId,
    required this.wardId,
    required this.status,
    required this.effectiveSeverity,
    required this.escalationLevel,
    this.slaResponseDueAt,
    this.slaResolutionDueAt,
    required this.isBreached,
    required this.isApproaching,
    required this.isUnassigned,
    this.minutesRemaining,
  });

  factory SlaAlertItem({
    required int complaintId,
    required String trackingCode,
    required int cityId,
    int? departmentId,
    required int wardId,
    required _ide3523z.ComplaintStatus status,
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required _ievjb3js.EscalationLevel escalationLevel,
    DateTime? slaResponseDueAt,
    DateTime? slaResolutionDueAt,
    required bool isBreached,
    required bool isApproaching,
    required bool isUnassigned,
    int? minutesRemaining,
  }) = _SlaAlertItemImpl;

  factory SlaAlertItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return SlaAlertItem(
      complaintId: jsonSerialization['complaintId'] as int,
      trackingCode: jsonSerialization['trackingCode'] as String,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      wardId: jsonSerialization['wardId'] as int,
      status: _ide3523z.ComplaintStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      effectiveSeverity: _i32jr0v4.SeverityLevel.fromJson(
        (jsonSerialization['effectiveSeverity'] as String),
      ),
      escalationLevel: _ievjb3js.EscalationLevel.fromJson(
        (jsonSerialization['escalationLevel'] as String),
      ),
      slaResponseDueAt: jsonSerialization['slaResponseDueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['slaResponseDueAt'],
            ),
      slaResolutionDueAt: jsonSerialization['slaResolutionDueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['slaResolutionDueAt'],
            ),
      isBreached: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isBreached'],
      ),
      isApproaching: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isApproaching'],
      ),
      isUnassigned: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isUnassigned'],
      ),
      minutesRemaining: jsonSerialization['minutesRemaining'] as int?,
    );
  }

  int complaintId;

  String trackingCode;

  int cityId;

  int? departmentId;

  int wardId;

  _ide3523z.ComplaintStatus status;

  _i32jr0v4.SeverityLevel effectiveSeverity;

  _ievjb3js.EscalationLevel escalationLevel;

  DateTime? slaResponseDueAt;

  DateTime? slaResolutionDueAt;

  bool isBreached;

  bool isApproaching;

  bool isUnassigned;

  int? minutesRemaining;

  /// Returns a shallow copy of this [SlaAlertItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SlaAlertItem copyWith({
    int? complaintId,
    String? trackingCode,
    int? cityId,
    int? departmentId,
    int? wardId,
    _ide3523z.ComplaintStatus? status,
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    _ievjb3js.EscalationLevel? escalationLevel,
    DateTime? slaResponseDueAt = const _isc.$UndefinedDateTime(),
    DateTime? slaResolutionDueAt = const _isc.$UndefinedDateTime(),
    bool? isBreached,
    bool? isApproaching,
    bool? isUnassigned,
    int? minutesRemaining,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SlaAlertItem',
      'complaintId': complaintId,
      'trackingCode': trackingCode,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'wardId': wardId,
      'status': status.toJson(),
      'effectiveSeverity': effectiveSeverity.toJson(),
      'escalationLevel': escalationLevel.toJson(),
      if (slaResponseDueAt != null)
        'slaResponseDueAt': slaResponseDueAt?.toJson(),
      if (slaResolutionDueAt != null)
        'slaResolutionDueAt': slaResolutionDueAt?.toJson(),
      'isBreached': isBreached,
      'isApproaching': isApproaching,
      'isUnassigned': isUnassigned,
      if (minutesRemaining != null) 'minutesRemaining': minutesRemaining,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SlaAlertItem',
      'complaintId': complaintId,
      'trackingCode': trackingCode,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'wardId': wardId,
      'status': status.toJson(),
      'effectiveSeverity': effectiveSeverity.toJson(),
      'escalationLevel': escalationLevel.toJson(),
      if (slaResponseDueAt != null)
        'slaResponseDueAt': slaResponseDueAt?.toJson(),
      if (slaResolutionDueAt != null)
        'slaResolutionDueAt': slaResolutionDueAt?.toJson(),
      'isBreached': isBreached,
      'isApproaching': isApproaching,
      'isUnassigned': isUnassigned,
      if (minutesRemaining != null) 'minutesRemaining': minutesRemaining,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SlaAlertItemImpl extends SlaAlertItem {
  _SlaAlertItemImpl({
    required int complaintId,
    required String trackingCode,
    required int cityId,
    int? departmentId,
    required int wardId,
    required _ide3523z.ComplaintStatus status,
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required _ievjb3js.EscalationLevel escalationLevel,
    DateTime? slaResponseDueAt,
    DateTime? slaResolutionDueAt,
    required bool isBreached,
    required bool isApproaching,
    required bool isUnassigned,
    int? minutesRemaining,
  }) : super._(
         complaintId: complaintId,
         trackingCode: trackingCode,
         cityId: cityId,
         departmentId: departmentId,
         wardId: wardId,
         status: status,
         effectiveSeverity: effectiveSeverity,
         escalationLevel: escalationLevel,
         slaResponseDueAt: slaResponseDueAt,
         slaResolutionDueAt: slaResolutionDueAt,
         isBreached: isBreached,
         isApproaching: isApproaching,
         isUnassigned: isUnassigned,
         minutesRemaining: minutesRemaining,
       );

  /// Returns a shallow copy of this [SlaAlertItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SlaAlertItem copyWith({
    int? complaintId,
    String? trackingCode,
    int? cityId,
    Object? departmentId = _Undefined,
    int? wardId,
    _ide3523z.ComplaintStatus? status,
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    _ievjb3js.EscalationLevel? escalationLevel,
    DateTime? slaResponseDueAt = const _isc.$UndefinedDateTime(),
    DateTime? slaResolutionDueAt = const _isc.$UndefinedDateTime(),
    bool? isBreached,
    bool? isApproaching,
    bool? isUnassigned,
    Object? minutesRemaining = _Undefined,
  }) {
    return SlaAlertItem(
      complaintId: complaintId ?? this.complaintId,
      trackingCode: trackingCode ?? this.trackingCode,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      wardId: wardId ?? this.wardId,
      status: status ?? this.status,
      effectiveSeverity: effectiveSeverity ?? this.effectiveSeverity,
      escalationLevel: escalationLevel ?? this.escalationLevel,
      slaResponseDueAt: slaResponseDueAt is _isc.UndefinedSentinel
          ? this.slaResponseDueAt
          : slaResponseDueAt,
      slaResolutionDueAt: slaResolutionDueAt is _isc.UndefinedSentinel
          ? this.slaResolutionDueAt
          : slaResolutionDueAt,
      isBreached: isBreached ?? this.isBreached,
      isApproaching: isApproaching ?? this.isApproaching,
      isUnassigned: isUnassigned ?? this.isUnassigned,
      minutesRemaining: minutesRemaining is int?
          ? minutesRemaining
          : this.minutesRemaining,
    );
  }
}
