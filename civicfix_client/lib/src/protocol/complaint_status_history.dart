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
import 'complaint_status.dart' as _is7l8yh9;

abstract class ComplaintStatusHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComplaintStatusHistory._({
    this.id,
    required this.complaintId,
    this.previousStatus,
    required this.newStatus,
    required this.changedByUserIdentifier,
    this.reason,
    this.notes,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  factory ComplaintStatusHistory({
    int? id,
    required int complaintId,
    _is7l8yh9.ComplaintStatus? previousStatus,
    required _is7l8yh9.ComplaintStatus newStatus,
    required String changedByUserIdentifier,
    String? reason,
    String? notes,
    DateTime? timestamp,
  }) = _ComplaintStatusHistoryImpl;

  factory ComplaintStatusHistory.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ComplaintStatusHistory(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as int,
      previousStatus: jsonSerialization['previousStatus'] == null
          ? null
          : _is7l8yh9.ComplaintStatus.fromJson(
              (jsonSerialization['previousStatus'] as String),
            ),
      newStatus: _is7l8yh9.ComplaintStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      changedByUserIdentifier:
          jsonSerialization['changedByUserIdentifier'] as String,
      reason: jsonSerialization['reason'] as String?,
      notes: jsonSerialization['notes'] as String?,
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

  _is7l8yh9.ComplaintStatus? previousStatus;

  _is7l8yh9.ComplaintStatus newStatus;

  String changedByUserIdentifier;

  String? reason;

  String? notes;

  DateTime timestamp;

  /// Returns a shallow copy of this [ComplaintStatusHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComplaintStatusHistory copyWith({
    int? id,
    int? complaintId,
    _is7l8yh9.ComplaintStatus? previousStatus,
    _is7l8yh9.ComplaintStatus? newStatus,
    String? changedByUserIdentifier,
    String? reason,
    String? notes,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComplaintStatusHistory',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      'changedByUserIdentifier': changedByUserIdentifier,
      if (reason != null) 'reason': reason,
      if (notes != null) 'notes': notes,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComplaintStatusHistory',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      'changedByUserIdentifier': changedByUserIdentifier,
      if (reason != null) 'reason': reason,
      if (notes != null) 'notes': notes,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComplaintStatusHistoryImpl extends ComplaintStatusHistory {
  _ComplaintStatusHistoryImpl({
    int? id,
    required int complaintId,
    _is7l8yh9.ComplaintStatus? previousStatus,
    required _is7l8yh9.ComplaintStatus newStatus,
    required String changedByUserIdentifier,
    String? reason,
    String? notes,
    DateTime? timestamp,
  }) : super._(
         id: id,
         complaintId: complaintId,
         previousStatus: previousStatus,
         newStatus: newStatus,
         changedByUserIdentifier: changedByUserIdentifier,
         reason: reason,
         notes: notes,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [ComplaintStatusHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComplaintStatusHistory copyWith({
    Object? id = _Undefined,
    int? complaintId,
    Object? previousStatus = _Undefined,
    _is7l8yh9.ComplaintStatus? newStatus,
    String? changedByUserIdentifier,
    Object? reason = _Undefined,
    Object? notes = _Undefined,
    DateTime? timestamp,
  }) {
    return ComplaintStatusHistory(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      previousStatus: previousStatus is _is7l8yh9.ComplaintStatus?
          ? previousStatus
          : this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      changedByUserIdentifier:
          changedByUserIdentifier ?? this.changedByUserIdentifier,
      reason: reason is String? ? reason : this.reason,
      notes: notes is String? ? notes : this.notes,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
