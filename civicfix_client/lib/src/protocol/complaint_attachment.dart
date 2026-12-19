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

abstract class ComplaintAttachment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComplaintAttachment._({
    this.id,
    required this.complaintId,
    required this.uploadedByUserIdentifier,
    String? storageId,
    required this.storagePath,
    required this.fileName,
    required this.contentType,
    String? purpose,
    bool? isVerified,
    this.sizeBytes,
    DateTime? createdAt,
  }) : storageId = storageId ?? 'private',
       purpose = purpose ?? 'evidence',
       isVerified = isVerified ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ComplaintAttachment({
    int? id,
    required int complaintId,
    required String uploadedByUserIdentifier,
    String? storageId,
    required String storagePath,
    required String fileName,
    required String contentType,
    String? purpose,
    bool? isVerified,
    int? sizeBytes,
    DateTime? createdAt,
  }) = _ComplaintAttachmentImpl;

  factory ComplaintAttachment.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComplaintAttachment(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as int,
      uploadedByUserIdentifier:
          jsonSerialization['uploadedByUserIdentifier'] as String,
      storageId: jsonSerialization['storageId'] as String?,
      storagePath: jsonSerialization['storagePath'] as String,
      fileName: jsonSerialization['fileName'] as String,
      contentType: jsonSerialization['contentType'] as String,
      purpose: jsonSerialization['purpose'] as String?,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      sizeBytes: jsonSerialization['sizeBytes'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int complaintId;

  String uploadedByUserIdentifier;

  String storageId;

  String storagePath;

  String fileName;

  String contentType;

  String purpose;

  bool isVerified;

  int? sizeBytes;

  DateTime createdAt;

  /// Returns a shallow copy of this [ComplaintAttachment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComplaintAttachment copyWith({
    int? id,
    int? complaintId,
    String? uploadedByUserIdentifier,
    String? storageId,
    String? storagePath,
    String? fileName,
    String? contentType,
    String? purpose,
    bool? isVerified,
    int? sizeBytes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComplaintAttachment',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'uploadedByUserIdentifier': uploadedByUserIdentifier,
      'storageId': storageId,
      'storagePath': storagePath,
      'fileName': fileName,
      'contentType': contentType,
      'purpose': purpose,
      'isVerified': isVerified,
      if (sizeBytes != null) 'sizeBytes': sizeBytes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComplaintAttachment',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'uploadedByUserIdentifier': uploadedByUserIdentifier,
      'storageId': storageId,
      'storagePath': storagePath,
      'fileName': fileName,
      'contentType': contentType,
      'purpose': purpose,
      'isVerified': isVerified,
      if (sizeBytes != null) 'sizeBytes': sizeBytes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComplaintAttachmentImpl extends ComplaintAttachment {
  _ComplaintAttachmentImpl({
    int? id,
    required int complaintId,
    required String uploadedByUserIdentifier,
    String? storageId,
    required String storagePath,
    required String fileName,
    required String contentType,
    String? purpose,
    bool? isVerified,
    int? sizeBytes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         complaintId: complaintId,
         uploadedByUserIdentifier: uploadedByUserIdentifier,
         storageId: storageId,
         storagePath: storagePath,
         fileName: fileName,
         contentType: contentType,
         purpose: purpose,
         isVerified: isVerified,
         sizeBytes: sizeBytes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ComplaintAttachment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComplaintAttachment copyWith({
    Object? id = _Undefined,
    int? complaintId,
    String? uploadedByUserIdentifier,
    String? storageId,
    String? storagePath,
    String? fileName,
    String? contentType,
    String? purpose,
    bool? isVerified,
    Object? sizeBytes = _Undefined,
    DateTime? createdAt,
  }) {
    return ComplaintAttachment(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      uploadedByUserIdentifier:
          uploadedByUserIdentifier ?? this.uploadedByUserIdentifier,
      storageId: storageId ?? this.storageId,
      storagePath: storagePath ?? this.storagePath,
      fileName: fileName ?? this.fileName,
      contentType: contentType ?? this.contentType,
      purpose: purpose ?? this.purpose,
      isVerified: isVerified ?? this.isVerified,
      sizeBytes: sizeBytes is int? ? sizeBytes : this.sizeBytes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
