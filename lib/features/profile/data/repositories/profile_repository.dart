import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../auth/data/models/auth_models.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(dioProvider));
});

class ProfileRepository {
  final Dio _dio;

  ProfileRepository(this._dio);

  Future<UserModel> updateProfile({
    required String name,
    String? email,
  }) async {
    try {
      debugPrint('👤 UPDATE PROFILE');
      final response = await _dio.put('/profile', data: {
        'name': name,
        if (email != null) 'email': email,
      });

      if (response.statusCode == 200) {
        return _parseUser(response.data);
      }
      throw Exception('Failed to update profile');
    } on DioException catch (e, stackTrace) {
      debugPrint('❌ Update profile error: $e');
      debugPrint('❌ Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    try {
      debugPrint('🔒 CHANGE PASSWORD');
      final response = await _dio.put('/profile/password', data: {
        'current_password': currentPassword,
        'password': newPassword,
        'password_confirmation': newPasswordConfirmation,
      });

      if (response.statusCode != 200) {
        throw Exception('Failed to change password');
      }
      debugPrint('✅ Password changed');
    } on DioException catch (e, stackTrace) {
      debugPrint('❌ Change password error: $e');
      debugPrint('❌ Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<UserModel> uploadProfilePhoto(String filePath) async {
    try {
      debugPrint('📷 UPLOAD PROFILE PHOTO');
      final formData = FormData.fromMap({
        'photo': await MultipartFile.fromFile(filePath),
      });

      final response = await _dio.post('/profile/photo', data: formData);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return _parseUser(response.data);
      }
      throw Exception('Failed to upload profile photo');
    } on DioException catch (e, stackTrace) {
      debugPrint('❌ Upload photo error: $e');
      debugPrint('❌ Stack trace: $stackTrace');
      rethrow;
    }
  }

  UserModel _parseUser(dynamic data) {
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      if (map['data'] is Map) {
        final inner = Map<String, dynamic>.from(map['data'] as Map);
        if (inner['user'] is Map) {
          return UserModel.fromJson(Map<String, dynamic>.from(inner['user'] as Map));
        }
        return UserModel.fromJson(inner);
      }
      if (map['user'] is Map) {
        return UserModel.fromJson(Map<String, dynamic>.from(map['user'] as Map));
      }
      return UserModel.fromJson(map);
    }
    return const UserModel();
  }
}
