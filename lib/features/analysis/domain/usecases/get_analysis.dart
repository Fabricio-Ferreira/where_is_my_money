import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/analysis/domain/entities/analysis_entity.dart';
import 'package:finance_ai/features/analysis/domain/repositories/analysis_repository.dart';

class GetAnalysis implements UseCase<AnalysisEntity, String> {
  final AnalysisRepository repository;
  const GetAnalysis(this.repository);

  @override
  Future<Either<Failure, AnalysisEntity>> call(
    String analysisId,
  ) {
    return repository.getAnalysis(analysisId);
  }
}
