import 'package:dartz/dartz.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  });

  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future<Either<Failure, Unit>> signOut();

  Future<Either<Failure, UserEntity>> getCurrentUser();

  Stream<UserEntity?> get authStateChanges;

  Future<Either<Failure, Unit>> sendPasswordResetEmail({
    required String email,
    String? redirectTo,
  });
}
