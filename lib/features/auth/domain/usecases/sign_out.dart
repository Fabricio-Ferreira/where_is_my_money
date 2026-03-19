import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/auth/domain/repositories/auth_repository.dart';

class SignOut implements UseCase<Unit, NoParams> {
  final AuthRepository repository;

  const SignOut(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repository.signOut();
  }
}
