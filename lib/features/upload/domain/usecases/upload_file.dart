import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/upload/domain/entities/upload_entity.dart';
import 'package:finance_ai/features/upload/domain/repositories/upload_repository.dart';

class UploadFile implements UseCase<UploadEntity, UploadFileParams> {
  final UploadRepository repository;

  const UploadFile(this.repository);

  @override
  Future<Either<Failure, UploadEntity>> call(
    UploadFileParams params,
  ) {
    return repository.uploadFile(
      fileName: params.fileName,
      fileBytes: params.fileBytes,
      fileType: params.fileType,
    );
  }
}

class UploadFileParams {
  final String fileName;
  final Uint8List fileBytes;
  final String fileType;

  const UploadFileParams({
    required this.fileName,
    required this.fileBytes,
    required this.fileType,
  });
}
