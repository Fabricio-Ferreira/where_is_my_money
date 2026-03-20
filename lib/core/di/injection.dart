import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:finance_ai/core/network/supabase_client_provider.dart';
import 'package:finance_ai/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:finance_ai/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:finance_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:finance_ai/features/auth/domain/usecases/get_current_user.dart';
import 'package:finance_ai/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:finance_ai/features/auth/domain/usecases/sign_out.dart';
import 'package:finance_ai/features/auth/domain/usecases/send_password_reset_email.dart';
import 'package:finance_ai/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:finance_ai/features/upload/data/datasources/upload_remote_data_source.dart';
import 'package:finance_ai/features/upload/data/repositories/upload_repository_impl.dart';
import 'package:finance_ai/features/upload/domain/repositories/upload_repository.dart';
import 'package:finance_ai/features/upload/domain/usecases/upload_file.dart';
import 'package:finance_ai/features/upload/domain/usecases/get_user_uploads.dart';
import 'package:finance_ai/features/upload/presentation/bloc/upload_bloc.dart';
import 'package:finance_ai/features/analysis/data/datasources/analysis_remote_data_source.dart';
import 'package:finance_ai/features/analysis/data/repositories/analysis_repository_impl.dart';
import 'package:finance_ai/features/analysis/domain/repositories/analysis_repository.dart';
import 'package:finance_ai/features/analysis/domain/usecases/run_analysis.dart';
import 'package:finance_ai/features/analysis/domain/usecases/get_analysis.dart';
import 'package:finance_ai/features/analysis/domain/usecases/get_user_analyses.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  getIt.registerLazySingleton<SupabaseClient>(
    () => SupabaseClientProvider.client,
  );

  // Auth - Data Sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt()),
  );

  // Auth - Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );

  // Auth - Use Cases
  getIt.registerLazySingleton(() => SignInWithEmail(getIt()));
  getIt.registerLazySingleton(() => SignUpWithEmail(getIt()));
  getIt.registerLazySingleton(() => SignOut(getIt()));
  getIt.registerLazySingleton(() => GetCurrentUser(getIt()));
  getIt.registerLazySingleton(() => SendPasswordResetEmail(getIt()));

  // Auth - Bloc
  getIt.registerFactory(
    () => AuthBloc(
      signInWithEmail: getIt(),
      signUpWithEmail: getIt(),
      signOut: getIt(),
      getCurrentUser: getIt(),
    ),
  );

  // Upload - Data Sources
  getIt.registerLazySingleton<UploadRemoteDataSource>(
    () => UploadRemoteDataSourceImpl(client: getIt()),
  );

  // Upload - Repository
  getIt.registerLazySingleton<UploadRepository>(
    () => UploadRepositoryImpl(remoteDataSource: getIt()),
  );

  // Upload - Use Cases
  getIt.registerLazySingleton(() => UploadFile(getIt()));
  getIt.registerLazySingleton(() => GetUserUploads(getIt()));

  // Upload - Bloc
  getIt.registerFactory(
    () => UploadBloc(uploadFile: getIt()),
  );

  // Analysis - Data Sources
  getIt.registerLazySingleton<AnalysisRemoteDataSource>(
    () => AnalysisRemoteDataSourceImpl(client: getIt()),
  );

  // Analysis - Repository
  getIt.registerLazySingleton<AnalysisRepository>(
    () => AnalysisRepositoryImpl(remoteDataSource: getIt()),
  );

  // Analysis - Use Cases
  getIt.registerLazySingleton(() => RunAnalysis(getIt()));
  getIt.registerLazySingleton(() => GetAnalysis(getIt()));
  getIt.registerLazySingleton(() => GetUserAnalyses(getIt()));

  // Analysis - Bloc
  getIt.registerFactory(
    () => AnalysisBloc(
      runAnalysis: getIt(),
      getAnalysis: getIt(),
      getUserAnalyses: getIt(),
    ),
  );
}
