import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/analysis/domain/entities/analysis_entity.dart';

abstract class AnalysisRepository {
  Future<Either<Failure, AnalysisEntity>> runAnalysis(
    String uploadId,
  );
  Future<Either<Failure, AnalysisEntity>> getAnalysis(
    String analysisId,
  );
  Future<Either<Failure, AnalysisEntity>> getAnalysisByUploadId(
    String uploadId,
  );
  Future<Either<Failure, List<AnalysisEntity>>> getUserAnalyses();
}
