import 'package:finance_ai/core/error/exceptions.dart' as core;
import 'package:finance_ai/features/auth/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  });

  Future<UserModel> signInWithGoogle();

  Future<void> signOut();

  Future<UserModel> getCurrentUser();

  Stream<UserModel?> get authStateChanges;

  Future<void> sendPasswordResetEmail({
    required String email,
    String? redirectTo,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient client;

  const AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw const core.AuthException('Sign in failed');
      }
      return _fetchProfile(response.user!.id);
    } on AuthException catch (e) {
      throw core.AuthException(e.message);
    } catch (e) {
      throw core.AuthException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );
      if (response.user == null) {
        throw const core.AuthException('Sign up failed');
      }
      if (response.session == null) {
        throw const core.AuthException(
          'Confirme seu email antes de acessar. Verifique sua caixa de entrada.',
        );
      }
      await client.from('profiles').upsert({
        'id': response.user!.id,
        'full_name': fullName,
        'email': email,
        'plan_type': 'free',
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });
      return _fetchProfile(response.user!.id);
    } on AuthException catch (e) {
      throw core.AuthException(e.message);
    } catch (e) {
      throw core.AuthException(e.toString());
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      await client.auth.signInWithOAuth(OAuthProvider.google);
      final user = client.auth.currentUser;
      if (user == null) {
        throw const core.AuthException('Google sign in failed');
      }
      return _fetchProfile(user.id);
    } on AuthException catch (e) {
      throw core.AuthException(e.message);
    } catch (e) {
      throw core.AuthException(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await client.auth.signOut();
    } on AuthException catch (e) {
      throw core.AuthException(e.message);
    } catch (e) {
      throw core.AuthException(e.toString());
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final user = client.auth.currentUser;
      if (user == null) {
        throw const core.AuthException('No current user');
      }
      return _fetchProfile(user.id);
    } on AuthException catch (e) {
      throw core.AuthException(e.message);
    } catch (e) {
      throw core.AuthException(e.toString());
    }
  }

  @override
  Future<void> sendPasswordResetEmail({
    required String email,
    String? redirectTo,
  }) async {
    try {
      await client.auth.resetPasswordForEmail(
        email,
        redirectTo: redirectTo,
      );
    } on AuthException catch (e) {
      throw core.AuthException(e.message);
    } catch (e) {
      throw core.AuthException(e.toString());
    }
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return client.auth.onAuthStateChange.asyncMap((event) async {
      if (event.session?.user != null) {
        try {
          return await _fetchProfile(event.session!.user.id);
        } catch (_) {
          return null;
        }
      }
      return null;
    });
  }

  Future<UserModel> _fetchProfile(String userId) async {
    try {
      final data = await client
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();
      return UserModel.fromJson(data);
    } on AuthException catch (e) {
      throw core.AuthException(
        'Failed to fetch profile: ${e.message}',
      );
    } catch (e) {
      throw core.AuthException(
        'Failed to fetch profile: ${e.toString()}',
      );
    }
  }
}
