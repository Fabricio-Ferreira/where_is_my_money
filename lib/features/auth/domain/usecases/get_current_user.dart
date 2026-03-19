import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/auth/domain/entities/user_entity.dart';
import 'package:finance_ai/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUser implements UseCase<UserEntity, NoParams> {
  final AuthRepository repository;

  const GetCurrentUser(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) {
    return repository.getCurrentUser();
  }
}
