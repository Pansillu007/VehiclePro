import 'dart:convert';
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../models/auth_models.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  AuthRepository(this._dio, this._storage);

  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await _dio.post('/login', data: {
        'email': email,
        'password': password,
      });
      return _handleAuthResponse(response, 'Login failed');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<AuthResponse> register(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/register', data: data);
      return _handleAuthResponse(response, 'Registration failed');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<AuthResponse> loginWithGoogle({
    required String idToken,
    required String email,
    required String name,
  }) async {
    try {
      debugPrint('🔵 GOOGLE LOGIN - Verifying with backend...');
      
      final response = await _dio.post('/auth/google', data: {
        'id_token': idToken,
        'email': email,
        'name': name,
      });

      debugPrint('✅ GOOGLE LOGIN - Success');
      return _handleAuthResponse(response, 'Google login failed');
    } on DioException catch (e) {
      debugPrint('❌ GOOGLE LOGIN - DioError: ${e.type} | Msg: ${e.message}');
      if (e.response != null) {
        debugPrint('❌ GOOGLE LOGIN - Status: ${e.response?.statusCode} | Data: ${e.response?.data}');
      }
      throw _handleDioError(e);
    } catch (e) {
      debugPrint('❌ GOOGLE LOGIN - Unexpected error: $e');
      rethrow;
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      final response = await _dio.post('/forgot-password', data: {'email': email});
      if (response.statusCode != 200) {
        throw _parseErrorResponse(response.data, 'Failed to send reset email');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<AuthResponse> _handleAuthResponse(
    Response<dynamic> response,
    String fallback,
  ) async {
    final responseData = response.data;

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw _parseErrorResponse(responseData, fallback);
    }

    if (responseData is! Map<String, dynamic>) {
      throw Exception('Invalid server response');
    }

    final authResponse = AuthResponse.fromJson(responseData);

    if (!authResponse.success || authResponse.data.token.isEmpty) {
      throw _parseErrorResponse(responseData, fallback);
    }

    await _storage.write(key: AppConstants.tokenKey, value: authResponse.data.token);
    await _storage.write(key: AppConstants.userKey, value: jsonEncode(authResponse.data.user.toJson()));

    return authResponse;
  }

  Future<void> logout() async {
    try {
      await _dio.post('/logout');
    } catch (_) {
    } finally {
      await _storage.delete(key: AppConstants.tokenKey);
      await _storage.delete(key: AppConstants.userKey);
    }
  }

  Future<String?> getToken() async => await _storage.read(key: AppConstants.tokenKey);

  Future<UserModel?> getCurrentUser() async {
    try {
      final response = await _dio.get('/user');
      if (response.statusCode == 200) {
        final data = response.data;
        final userMap = data is Map && data.containsKey('data') ? data['data'] : data;
        final user = UserModel.fromJson(Map<String, dynamic>.from(userMap));
        await _storage.write(key: AppConstants.userKey, value: jsonEncode(user.toJson()));
        return user;
      }
      return null;
    } catch (e) {
      final cached = await _storage.read(key: AppConstants.userKey);
      if (cached != null) return UserModel.fromJson(jsonDecode(cached));
      return null;
    }
  }

  Exception _parseErrorResponse(dynamic responseData, String fallback) {
    if (responseData is Map<String, dynamic>) {
      final message = responseData['message'] ?? responseData['error'] ?? fallback;
      return Exception(message.toString());
    }
    return Exception(fallback);
  }

  Exception _handleDioError(DioException e) {
    if (e.type == DioExceptionType.receiveTimeout) {
      return Exception('Server is not responding. Please check if the backend is running and reachable from this network.');
    }
    if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
      return Exception('Cannot connect to the server. Please check your internet connection.');
    }
    return Exception('Network Error: ${e.message}');
  }
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(
    ref.watch(dioProvider),
    ref.watch(secureStorageProvider),
  );
}
