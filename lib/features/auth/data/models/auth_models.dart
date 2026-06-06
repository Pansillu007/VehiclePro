import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/json_utils.dart';

part 'auth_models.freezed.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @Default(0) int id,
    @Default('') String name,
    @Default('') String email,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    @JsonKey(name: 'role') String? role,
    @JsonKey(name: 'vehicles_count') @Default(0) int vehiclesCount,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'email_verified_at') String? emailVerifiedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: JsonUtils.safeInt(json['id']),
      name: JsonUtils.safeString(json['name']),
      email: JsonUtils.safeString(json['email']),
      profilePhotoUrl: json['profile_photo_url'] as String?,
      role: json['role'] as String?,
      vehiclesCount: JsonUtils.safeInt(json['vehicles_count']),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      emailVerifiedAt: json['email_verified_at'] as String?,
    );
  }
}

@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    @JsonKey(name: 'success') required bool success,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') required AuthData data,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    debugPrint('🔄 PARSING AUTH RESPONSE: $json');

    return AuthResponse(
      success: json['success'] == true,
      message: json['message'] as String?,
      data: AuthData.fromJson(JsonUtils.safeMap(json['data'])),
    );
  }
}

@freezed
class AuthData with _$AuthData {
  const factory AuthData({
    @JsonKey(name: 'user') required UserModel user,
    @JsonKey(name: 'token') required String token,
  }) = _AuthData;

  factory AuthData.fromJson(Map<String, dynamic> json) {
    return AuthData(
      user: UserModel.fromJson(JsonUtils.safeMap(json['user'])),
      token: JsonUtils.safeString(json['token']),
    );
  }
}

/// Extensions to provide toJson without requiring build_runner re-sync for internal methods.
extension UserModelX on UserModel {
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'profile_photo_url': profilePhotoUrl,
        'role': role,
        'vehicles_count': vehiclesCount,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'email_verified_at': emailVerifiedAt,
      };
}

extension AuthResponseX on AuthResponse {
  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data.toJson(),
      };
}

extension AuthDataX on AuthData {
  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
        'token': token,
      };
}
