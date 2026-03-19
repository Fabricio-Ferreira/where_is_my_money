import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/exceptions.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/analysis/data/datasources/analysis_remote_data_source.dart';
import 'package:finance_ai/features/analysis/domain/entities/analysis_entity.dart';
import 'package:finance_ai/features/analysis/domain/repositories/analysis_repository.dart';

class AnalysisRepositoryImpl implements AnalysisRepository {
  final AnalysisRemoteDataSource remoteDataSource;
  const AnalysisRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, AnalysisEntity>> runAnalysis(
    String uploadId,
  ) async {
    try {
      final result =
          await remoteDataSource.runAnalysis(uploadId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, AnalysisEntity>> getAnalysis(
    String analysisId,
  ) async {
    try {
      final result =
          await remoteDataSource.getAnalysis(analysisId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, AnalysisEntity>>
      getAnalysisByUploadId(String uploadId) async {
    try {
      final result = await remoteDataSource
          .getAnalysisByUploadId(uploadId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<AnalysisEntity>>>
      getUserAnalyses() async {
    try {
      final result =
          await remoteDataSource.getUserAnalyses();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
