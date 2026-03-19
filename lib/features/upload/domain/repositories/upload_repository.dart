import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/upload/domain/entities/upload_entity.dart';

abstract class UploadRepository {
  Future<Either<Failure, UploadEntity>> uploadFile({
    required String fileName,
    required Uint8List fileBytes,
    required String fileType,
  });

  Future<Either<Failure, UploadEntity>> getUploadStatus(
    String uploadId,
  );

  Future<Either<Failure, List<UploadEntity>>> getUserUploads();
}
