import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/auth/domain/repositories/auth_repository.dart';

class SendPasswordResetEmail
    implements UseCase<Unit, SendPasswordResetEmailParams> {
  final AuthRepository repository;

  const SendPasswordResetEmail(this.repository);

  @override
  Future<Either<Failure, Unit>> call(SendPasswordResetEmailParams params) {
    return repository.sendPasswordResetEmail(
      email: params.email,
      redirectTo: params.redirectTo,
    );
  }
}

class SendPasswordResetEmailParams {
  final String email;
  final String? redirectTo;

  const SendPasswordResetEmailParams({
    required this.email,
    this.redirectTo,
  });
}
