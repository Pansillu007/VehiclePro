import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/local_notification_service.dart';
import '../models/notification_model.dart';

part 'notification_repository.g.dart';

class NotificationRepository {
  final Box _box;

  NotificationRepository(this._box);

  Future<List<NotificationModel>> getNotifications() async {
    try {
      final List<dynamic> rawData = _box.values.toList();
      final List<NotificationModel> notifications = rawData.map((e) {
        final Map<String, dynamic> map = Map<String, dynamic>.from(jsonDecode(e as String));
        return NotificationModel.fromJson(map);
      }).toList();
      
      // Sort by date descending
      notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return notifications;
    } catch (e) {
      debugPrint('❌ Error loading local notifications: $e');
      return [];
    }
  }

  Future<void> addNotification({
    required String title,
    required String message,
    String? type,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final notification = NotificationModel(
      id: id,
      title: title,
      message: message,
      isRead: false,
      createdAt: DateTime.now().toIso8601String(),
      type: type,
    );

    await _box.put(id.toString(), jsonEncode(notification.toJson()));
    
    // Also show a system notification
    await LocalNotificationService.showNotification(
      id: id,
      title: title,
      body: message,
    );
  }

  Future<void> markAsRead(int id) async {
    final raw = _box.get(id.toString());
    if (raw != null) {
      final map = Map<String, dynamic>.from(jsonDecode(raw as String));
      final notification = NotificationModel.fromJson(map);
      final updated = notification.copyWith(isRead: true);
      await _box.put(id.toString(), jsonEncode(updated.toJson()));
    }
  }

  Future<void> markAllAsRead() async {
    final keys = _box.keys;
    for (var key in keys) {
      final raw = _box.get(key);
      if (raw != null) {
        final map = Map<String, dynamic>.from(jsonDecode(raw as String));
        final notification = NotificationModel.fromJson(map);
        final updated = notification.copyWith(isRead: true);
        await _box.put(key, jsonEncode(updated.toJson()));
      }
    }
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}

@riverpod
NotificationRepository notificationRepository(NotificationRepositoryRef ref) {
  return NotificationRepository(Hive.box(AppConstants.notificationBox));
}
