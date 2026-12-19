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
import 'package:civicfix_client/src/protocol/protocol.dart' as _iqnny6r3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../assignment_history.dart' as _iwuoapyh;
import '../citizen_feedback.dart' as _ibo4ov3s;
import '../complaint.dart' as _imr6inrh;
import '../complaint_attachment.dart' as _i3pg6fst;
import '../complaint_status_history.dart' as _ix4sg004;
import '../severity_level.dart' as _i32jr0v4;

abstract class ComplaintDetailResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComplaintDetailResponse._({
    required this.complaint,
    required this.statusHistory,
    required this.attachments,
    required this.assignmentHistory,
    this.feedback,
    required this.linkedDuplicateCount,
    required this.effectiveSeverity,
    required this.isStaffView,
  });

  factory ComplaintDetailResponse({
    required _imr6inrh.Complaint complaint,
    required List<_ix4sg004.ComplaintStatusHistory> statusHistory,
    required List<_i3pg6fst.ComplaintAttachment> attachments,
    required List<_iwuoapyh.AssignmentHistory> assignmentHistory,
    _ibo4ov3s.CitizenFeedback? feedback,
    required int linkedDuplicateCount,
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required bool isStaffView,
  }) = _ComplaintDetailResponseImpl;

  factory ComplaintDetailResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ComplaintDetailResponse(
      complaint: _iqnny6r3.Protocol().deserialize<_imr6inrh.Complaint>(
        jsonSerialization['complaint'],
      ),
      statusHistory: _iqnny6r3.Protocol()
          .deserialize<List<_ix4sg004.ComplaintStatusHistory>>(
            jsonSerialization['statusHistory'],
          ),
      attachments: _iqnny6r3.Protocol()
          .deserialize<List<_i3pg6fst.ComplaintAttachment>>(
            jsonSerialization['attachments'],
          ),
      assignmentHistory: _iqnny6r3.Protocol()
          .deserialize<List<_iwuoapyh.AssignmentHistory>>(
            jsonSerialization['assignmentHistory'],
          ),
      feedback: jsonSerialization['feedback'] == null
          ? null
          : _iqnny6r3.Protocol().deserialize<_ibo4ov3s.CitizenFeedback>(
              jsonSerialization['feedback'],
            ),
      linkedDuplicateCount: jsonSerialization['linkedDuplicateCount'] as int,
      effectiveSeverity: _i32jr0v4.SeverityLevel.fromJson(
        (jsonSerialization['effectiveSeverity'] as String),
      ),
      isStaffView: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isStaffView'],
      ),
    );
  }

  _imr6inrh.Complaint complaint;

  List<_ix4sg004.ComplaintStatusHistory> statusHistory;

  List<_i3pg6fst.ComplaintAttachment> attachments;

  List<_iwuoapyh.AssignmentHistory> assignmentHistory;

  _ibo4ov3s.CitizenFeedback? feedback;

  int linkedDuplicateCount;

  _i32jr0v4.SeverityLevel effectiveSeverity;

  bool isStaffView;

  /// Returns a shallow copy of this [ComplaintDetailResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComplaintDetailResponse copyWith({
    _imr6inrh.Complaint? complaint,
    List<_ix4sg004.ComplaintStatusHistory>? statusHistory,
    List<_i3pg6fst.ComplaintAttachment>? attachments,
    List<_iwuoapyh.AssignmentHistory>? assignmentHistory,
    _ibo4ov3s.CitizenFeedback? feedback =
        const _UndefinedComplaintDetailResponse$feedback(),
    int? linkedDuplicateCount,
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    bool? isStaffView,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComplaintDetailResponse',
      'complaint': complaint.toJson(),
      'statusHistory': statusHistory.toJson(valueToJson: (v) => v.toJson()),
      'attachments': attachments.toJson(valueToJson: (v) => v.toJson()),
      'assignmentHistory': assignmentHistory.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      if (feedback != null) 'feedback': feedback?.toJson(),
      'linkedDuplicateCount': linkedDuplicateCount,
      'effectiveSeverity': effectiveSeverity.toJson(),
      'isStaffView': isStaffView,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComplaintDetailResponse',
      'complaint': complaint.toJsonForProtocol(),
      'statusHistory': statusHistory.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'attachments': attachments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'assignmentHistory': assignmentHistory.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (feedback != null) 'feedback': feedback?.toJsonForProtocol(),
      'linkedDuplicateCount': linkedDuplicateCount,
      'effectiveSeverity': effectiveSeverity.toJson(),
      'isStaffView': isStaffView,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedComplaintDetailResponse$feedback extends _isc.UndefinedSentinel
    implements _ibo4ov3s.CitizenFeedback {
  const _UndefinedComplaintDetailResponse$feedback();
}

class _ComplaintDetailResponseImpl extends ComplaintDetailResponse {
  _ComplaintDetailResponseImpl({
    required _imr6inrh.Complaint complaint,
    required List<_ix4sg004.ComplaintStatusHistory> statusHistory,
    required List<_i3pg6fst.ComplaintAttachment> attachments,
    required List<_iwuoapyh.AssignmentHistory> assignmentHistory,
    _ibo4ov3s.CitizenFeedback? feedback,
    required int linkedDuplicateCount,
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required bool isStaffView,
  }) : super._(
         complaint: complaint,
         statusHistory: statusHistory,
         attachments: attachments,
         assignmentHistory: assignmentHistory,
         feedback: feedback,
         linkedDuplicateCount: linkedDuplicateCount,
         effectiveSeverity: effectiveSeverity,
         isStaffView: isStaffView,
       );

  /// Returns a shallow copy of this [ComplaintDetailResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComplaintDetailResponse copyWith({
    _imr6inrh.Complaint? complaint,
    List<_ix4sg004.ComplaintStatusHistory>? statusHistory,
    List<_i3pg6fst.ComplaintAttachment>? attachments,
    List<_iwuoapyh.AssignmentHistory>? assignmentHistory,
    _ibo4ov3s.CitizenFeedback? feedback =
        const _UndefinedComplaintDetailResponse$feedback(),
    int? linkedDuplicateCount,
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    bool? isStaffView,
  }) {
    return ComplaintDetailResponse(
      complaint: complaint ?? this.complaint.copyWith(),
      statusHistory:
          statusHistory ??
          this.statusHistory.map((e0) => e0.copyWith()).toList(),
      attachments:
          attachments ?? this.attachments.map((e0) => e0.copyWith()).toList(),
      assignmentHistory:
          assignmentHistory ??
          this.assignmentHistory.map((e0) => e0.copyWith()).toList(),
      feedback: feedback is _isc.UndefinedSentinel
          ? this.feedback?.copyWith()
          : feedback,
      linkedDuplicateCount: linkedDuplicateCount ?? this.linkedDuplicateCount,
      effectiveSeverity: effectiveSeverity ?? this.effectiveSeverity,
      isStaffView: isStaffView ?? this.isStaffView,
    );
  }
}
