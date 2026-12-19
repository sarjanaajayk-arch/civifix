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

abstract class AssignmentHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssignmentHistory._({
    this.id,
    required this.complaintId,
    this.previousOfficerId,
    this.newOfficerId,
    required this.assignedByUserIdentifier,
    bool? isManualOverride,
    required this.reason,
    DateTime? timestamp,
  }) : isManualOverride = isManualOverride ?? false,
       timestamp = timestamp ?? DateTime.now();

  factory AssignmentHistory({
    int? id,
    required int complaintId,
    int? previousOfficerId,
    int? newOfficerId,
    required String assignedByUserIdentifier,
    bool? isManualOverride,
    required String reason,
    DateTime? timestamp,
  }) = _AssignmentHistoryImpl;

  factory AssignmentHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssignmentHistory(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as int,
      previousOfficerId: jsonSerialization['previousOfficerId'] as int?,
      newOfficerId: jsonSerialization['newOfficerId'] as int?,
      assignedByUserIdentifier:
          jsonSerialization['assignedByUserIdentifier'] as String,
      isManualOverride: jsonSerialization['isManualOverride'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isManualOverride'],
            ),
      reason: jsonSerialization['reason'] as String,
      timestamp: jsonSerialization['timestamp'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int complaintId;

  int? previousOfficerId;

  int? newOfficerId;

  String assignedByUserIdentifier;

  bool isManualOverride;

  String reason;

  DateTime timestamp;

  /// Returns a shallow copy of this [AssignmentHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssignmentHistory copyWith({
    int? id,
    int? complaintId,
    int? previousOfficerId,
    int? newOfficerId,
    String? assignedByUserIdentifier,
    bool? isManualOverride,
    String? reason,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignmentHistory',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      if (previousOfficerId != null) 'previousOfficerId': previousOfficerId,
      if (newOfficerId != null) 'newOfficerId': newOfficerId,
      'assignedByUserIdentifier': assignedByUserIdentifier,
      'isManualOverride': isManualOverride,
      'reason': reason,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignmentHistory',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      if (previousOfficerId != null) 'previousOfficerId': previousOfficerId,
      if (newOfficerId != null) 'newOfficerId': newOfficerId,
      'assignedByUserIdentifier': assignedByUserIdentifier,
      'isManualOverride': isManualOverride,
      'reason': reason,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignmentHistoryImpl extends AssignmentHistory {
  _AssignmentHistoryImpl({
    int? id,
    required int complaintId,
    int? previousOfficerId,
    int? newOfficerId,
    required String assignedByUserIdentifier,
    bool? isManualOverride,
    required String reason,
    DateTime? timestamp,
  }) : super._(
         id: id,
         complaintId: complaintId,
         previousOfficerId: previousOfficerId,
         newOfficerId: newOfficerId,
         assignedByUserIdentifier: assignedByUserIdentifier,
         isManualOverride: isManualOverride,
         reason: reason,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [AssignmentHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssignmentHistory copyWith({
    Object? id = _Undefined,
    int? complaintId,
    Object? previousOfficerId = _Undefined,
    Object? newOfficerId = _Undefined,
    String? assignedByUserIdentifier,
    bool? isManualOverride,
    String? reason,
    DateTime? timestamp,
  }) {
    return AssignmentHistory(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      previousOfficerId: previousOfficerId is int?
          ? previousOfficerId
          : this.previousOfficerId,
      newOfficerId: newOfficerId is int? ? newOfficerId : this.newOfficerId,
      assignedByUserIdentifier:
          assignedByUserIdentifier ?? this.assignedByUserIdentifier,
      isManualOverride: isManualOverride ?? this.isManualOverride,
      reason: reason ?? this.reason,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
