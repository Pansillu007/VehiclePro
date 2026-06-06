import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/json_utils.dart';

part 'notification_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required int id,
    required String title,
    required String message,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'created_at') required String createdAt,
    String? type,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: JsonUtils.safeInt(json['id']),
      title: JsonUtils.safeString(json['title']),
      message: JsonUtils.safeString(json['message']),
      isRead: JsonUtils.safeBool(json['is_read'] ?? json['isRead']),
      createdAt: JsonUtils.safeString(json['created_at'] ?? json['createdAt']),
      type: json['type'] as String?,
    );
  }
}

extension NotificationModelX on NotificationModel {
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'message': message,
        'is_read': isRead,
        'created_at': createdAt,
        'type': type,
      };
}

// Shims to satisfy stale generated code without requiring a build_runner run
dynamic _$$NotificationModelImplFromJson(Map<String, dynamic> json) => NotificationModel.fromJson(json);
Map<String, dynamic> _$$NotificationModelImplToJson(dynamic instance) => (instance as NotificationModel).toJson();
