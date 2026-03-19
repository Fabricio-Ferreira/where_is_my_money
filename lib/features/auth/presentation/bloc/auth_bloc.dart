import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/auth/domain/usecases/get_current_user.dart';
import 'package:finance_ai/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:finance_ai/features/auth/domain/usecases/sign_out.dart';
import 'package:finance_ai/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_event.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInWithEmail _signInWithEmail;
  final SignUpWithEmail _signUpWithEmail;
  final SignOut _signOut;
  final GetCurrentUser _getCurrentUser;

  AuthBloc({
    required SignInWithEmail signInWithEmail,
    required SignUpWithEmail signUpWithEmail,
    required SignOut signOut,
    required GetCurrentUser getCurrentUser,
  })  : _signInWithEmail = signInWithEmail,
        _signUpWithEmail = signUpWithEmail,
        _signOut = signOut,
        _getCurrentUser = getCurrentUser,
        super(const AuthState.initial()) {
    on<AuthEvent>((event, emit) async {
      await event.map(
        signInWithEmail: (e) => _onSignInWithEmail(e.email, e.password, emit),
        signUpWithEmail: (e) =>
            _onSignUpWithEmail(e.email, e.password, e.fullName, emit),
        signInWithGoogle: (_) => _onSignInWithGoogle(emit),
        signOut: (_) => _onSignOut(emit),
        checkAuthStatus: (_) => _onCheckAuthStatus(emit),
      );
    });
  }

  Future<void> _onSignInWithEmail(
    String email,
    String password,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _signInWithEmail(
      SignInParams(email: email, password: password),
    );
    result.fold(
      (failure) => emit(AuthState.error(failure)),
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> _onSignUpWithEmail(
    String email,
    String password,
    String fullName,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _signUpWithEmail(
      SignUpParams(
        email: email,
        password: password,
        fullName: fullName,
      ),
    );
    result.fold(
      (failure) => emit(AuthState.error(failure)),
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> _onSignInWithGoogle(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
  }

  Future<void> _onSignOut(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await _signOut(const NoParams());
    result.fold(
      (failure) => emit(AuthState.error(failure)),
      (_) => emit(const AuthState.unauthenticated()),
    );
  }

  Future<void> _onCheckAuthStatus(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await _getCurrentUser(const NoParams());
    result.fold(
      (_) => emit(const AuthState.unauthenticated()),
      (user) => emit(AuthState.authenticated(user)),
    );
  }
}
