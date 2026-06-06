import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/notification_model.dart';
import '../data/repositories/notification_repository.dart';

part 'notification_provider.g.dart';

@riverpod
class Notifications extends _$Notifications {
  @override
  Future<List<NotificationModel>> build() async {
    return ref.watch(notificationRepositoryProvider).getNotifications();
  }

  Future<void> markAsRead(int id) async {
    final previousState = await future;
    
    // Optimistic update
    state = AsyncData(previousState.map((n) => n.id == id ? n.copyWith(isRead: true) : n).toList());

    try {
      await ref.read(notificationRepositoryProvider).markAsRead(id);
    } catch (e) {
      // Rollback on error
      state = AsyncData(previousState);
      rethrow;
    }
  }

  Future<void> markAllAsRead() async {
    final previousState = await future;

    // Optimistic update
    state = AsyncData(previousState.map((n) => n.copyWith(isRead: true)).toList());

    try {
      await ref.read(notificationRepositoryProvider).markAllAsRead();
    } catch (e) {
      // Rollback on error
      state = AsyncData(previousState);
      rethrow;
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(notificationRepositoryProvider).getNotifications());
  }

  /// Helper to generate a dummy local notification (For testing)
  Future<void> addTestNotification() async {
    await ref.read(notificationRepositoryProvider).addNotification(
      title: 'Vehicle Service Reminder',
      message: 'Your Toyota Camry is due for an oil change in 3 days.',
      type: 'reminder',
    );
    await refresh();
  }
}
