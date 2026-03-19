import 'dart:typed_data';

import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/upload/domain/entities/upload_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_state.freezed.dart';

@freezed
class UploadState with _$UploadState {
  const factory UploadState.initial() = _Initial;

  const factory UploadState.fileSelected({
    required String fileName,
    required Uint8List fileBytes,
    required String fileType,
  }) = _FileSelected;

  const factory UploadState.uploading({
    required String fileName,
  }) = _Uploading;

  const factory UploadState.uploaded(UploadEntity upload) = _Uploaded;

  const factory UploadState.error(Failure failure) = _Error;
}
