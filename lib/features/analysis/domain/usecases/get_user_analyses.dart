import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/analysis/domain/entities/analysis_entity.dart';
import 'package:finance_ai/features/analysis/domain/repositories/analysis_repository.dart';

class GetUserAnalyses
    implements UseCase<List<AnalysisEntity>, NoParams> {
  final AnalysisRepository repository;
  const GetUserAnalyses(this.repository);

  @override
  Future<Either<Failure, List<AnalysisEntity>>> call(
    NoParams params,
  ) {
    return repository.getUserAnalyses();
  }
}
