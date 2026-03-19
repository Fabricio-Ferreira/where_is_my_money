import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/upload/domain/entities/upload_entity.dart';
import 'package:finance_ai/features/upload/domain/repositories/upload_repository.dart';

class GetUserUploads
    implements UseCase<List<UploadEntity>, NoParams> {
  final UploadRepository repository;

  const GetUserUploads(this.repository);

  @override
  Future<Either<Failure, List<UploadEntity>>> call(
    NoParams params,
  ) {
    return repository.getUserUploads();
  }
}
