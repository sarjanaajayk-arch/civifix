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

abstract class AttachmentUploadRequestResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttachmentUploadRequestResult._({
    required this.attachmentId,
    required this.storageId,
    required this.storagePath,
    required this.uploadDescription,
  });

  factory AttachmentUploadRequestResult({
    required int attachmentId,
    required String storageId,
    required String storagePath,
    required String uploadDescription,
  }) = _AttachmentUploadRequestResultImpl;

  factory AttachmentUploadRequestResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AttachmentUploadRequestResult(
      attachmentId: jsonSerialization['attachmentId'] as int,
      storageId: jsonSerialization['storageId'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
    );
  }

  int attachmentId;

  String storageId;

  String storagePath;

  String uploadDescription;

  /// Returns a shallow copy of this [AttachmentUploadRequestResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttachmentUploadRequestResult copyWith({
    int? attachmentId,
    String? storageId,
    String? storagePath,
    String? uploadDescription,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttachmentUploadRequestResult',
      'attachmentId': attachmentId,
      'storageId': storageId,
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttachmentUploadRequestResult',
      'attachmentId': attachmentId,
      'storageId': storageId,
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AttachmentUploadRequestResultImpl extends AttachmentUploadRequestResult {
  _AttachmentUploadRequestResultImpl({
    required int attachmentId,
    required String storageId,
    required String storagePath,
    required String uploadDescription,
  }) : super._(
         attachmentId: attachmentId,
         storageId: storageId,
         storagePath: storagePath,
         uploadDescription: uploadDescription,
       );

  /// Returns a shallow copy of this [AttachmentUploadRequestResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttachmentUploadRequestResult copyWith({
    int? attachmentId,
    String? storageId,
    String? storagePath,
    String? uploadDescription,
  }) {
    return AttachmentUploadRequestResult(
      attachmentId: attachmentId ?? this.attachmentId,
      storageId: storageId ?? this.storageId,
      storagePath: storagePath ?? this.storagePath,
      uploadDescription: uploadDescription ?? this.uploadDescription,
    );
  }
}
