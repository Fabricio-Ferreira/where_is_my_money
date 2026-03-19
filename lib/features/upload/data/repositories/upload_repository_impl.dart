import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/exceptions.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/upload/data/datasources/upload_remote_data_source.dart';
import 'package:finance_ai/features/upload/domain/entities/upload_entity.dart';
import 'package:finance_ai/features/upload/domain/repositories/upload_repository.dart';

class UploadRepositoryImpl implements UploadRepository {
  final UploadRemoteDataSource remoteDataSource;

  const UploadRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UploadEntity>> uploadFile({
    required String fileName,
    required Uint8List fileBytes,
    required String fileType,
  }) async {
    try {
      final upload = await remoteDataSource.uploadFile(
        fileName: fileName,
        fileBytes: fileBytes,
        fileType: fileType,
      );
      return Right(upload);
    } on StorageException catch (e) {
      return Left(StorageFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, UploadEntity>> getUploadStatus(
    String uploadId,
  ) async {
    try {
      final upload =
          await remoteDataSource.getUploadStatus(uploadId);
      return Right(upload);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<UploadEntity>>> getUserUploads() async {
    try {
      final uploads = await remoteDataSource.getUserUploads();
      return Right(uploads);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
