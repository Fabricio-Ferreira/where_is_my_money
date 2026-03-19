import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_event.freezed.dart';

@freezed
class UploadEvent with _$UploadEvent {
  const factory UploadEvent.selectFile({
    required String fileName,
    required Uint8List fileBytes,
    required String fileType,
  }) = _SelectFile;

  const factory UploadEvent.uploadFile() = _UploadFile;

  const factory UploadEvent.clearFile() = _ClearFile;
}
