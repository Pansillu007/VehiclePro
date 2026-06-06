import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/google_auth_service.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/constants/app_constants.dart';
import '../data/models/auth_models.dart';
import '../data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  Future<UserModel?> build() async {
    debugPrint('🔄 AUTH PROVIDER - Initializing state...');
    final repository = ref.read(authRepositoryProvider);
    
    // 1. Check for token
    final token = await repository.getToken();
    if (token == null) {
      debugPrint('🛡️ AUTH PROVIDER - No token found');
      return null;
    }

    // 2. Normal session restoration
    try {
      final user = await repository.getCurrentUser();
      if (user != null) {
        debugPrint('✅ AUTH PROVIDER - Session restored: ${user.name}');
      }
      return user;
    } catch (e) {
      debugPrint('⚠️ AUTH PROVIDER - Session restoration failed: $e');
      return null;
    }
  }

  /// Standard login with email/password
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await ref.read(authRepositoryProvider).login(email, password);
      state = AsyncData(response.data.user);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
      rethrow;
    }
  }

  /// Registration with form data
  Future<void> register(Map<String, dynamic> data) async {
    state = const AsyncValue.loading();
    try {
      final response = await ref.read(authRepositoryProvider).register(data);
      state = AsyncData(response.data.user);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
      rethrow;
    }
  }

  /// Robust Google login flow
  Future<void> loginWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      final googleService = ref.read(googleAuthServiceProvider);
      final account = await googleService.signIn();

      if (account == null) {
        state = const AsyncValue.data(null);
        return;
      }

      final idToken = await googleService.getIdToken(account);
      if (idToken == null) throw Exception('Google Authentication Failed');

      final response = await ref.read(authRepositoryProvider).loginWithGoogle(
            idToken: idToken,
            email: account.email,
            name: account.displayName ?? account.email,
          );

      state = AsyncData(response.data.user);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await ref.read(googleAuthServiceProvider).signOut();
      await ref.read(authRepositoryProvider).logout();
      state = const AsyncValue.data(null);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }

  void setUser(UserModel user) {
    state = AsyncData(user);
  }
}
