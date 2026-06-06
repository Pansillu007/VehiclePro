import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';
import 'connectivity_service.dart';
import '../../features/vehicles/data/repositories/vehicle_repository.dart';
import '../../features/services/data/repositories/service_repository.dart';

/// Service responsible for background synchronization of offline data
class SyncService extends Notifier<SyncState> {
  @override
  SyncState build() {
    // Listen to connectivity changes to trigger sync
    ref.listen(isOnlineProvider, (previous, next) {
      if (next == true) {
        syncPendingData();
      }
    });
    
    return SyncState(isSyncing: false);
  }

  Future<void> syncPendingData() async {
    if (state.isSyncing) return;
    
    final isOnline = ref.read(isOnlineProvider);
    if (!isOnline) return;

    state = state.copyWith(isSyncing: true);
    debugPrint('🔄 SYNC SERVICE: Starting synchronization...');

    try {
      final box = Hive.box(AppConstants.settingsBox);
      
      // 1. Sync Pending Actions (Unified Queue)
      final List<dynamic> pendingActions = box.get('pending_actions', defaultValue: []);
      if (pendingActions.isNotEmpty) {
        debugPrint('🔄 SYNC SERVICE: Processing ${pendingActions.length} pending actions');
        
        final List<dynamic> remainingActions = [];
        
        for (final action in List.from(pendingActions)) {
          final String type = action['type']; // 'vehicle' or 'service'
          final String operation = action['operation']; // 'create', 'update', 'delete'
          final dynamic data = action['data'];
          final int? id = action['id'];
          final int? parentId = action['parentId']; // vehicleId for services

          try {
            if (type == 'vehicle') {
              final repo = ref.read(vehicleRepositoryProvider);
              if (operation == 'create') await repo.addVehicle(Map<String, dynamic>.from(data));
              else if (operation == 'update') await repo.updateVehicle(id!, Map<String, dynamic>.from(data));
              else if (operation == 'delete') await repo.deleteVehicle(id!);
            } else if (type == 'service') {
              final repo = ref.read(serviceRepositoryProvider);
              if (operation == 'create') await repo.addServiceRecord(parentId!, Map<String, dynamic>.from(data));
              else if (operation == 'update') await repo.updateServiceRecord(parentId!, id!, Map<String, dynamic>.from(data));
              else if (operation == 'delete') await repo.deleteServiceRecord(parentId!, id!);
            }
          } catch (e) {
            debugPrint('❌ SYNC SERVICE: Failed to sync $type $operation: $e');
            remainingActions.add(action);
          }
        }
        await box.put('pending_actions', remainingActions);
      }

      // 2. Backward Compatibility for old keys
      final List<dynamic> oldVehicles = box.get(AppConstants.pendingVehiclesKey, defaultValue: []);
      if (oldVehicles.isNotEmpty) {
        final repo = ref.read(vehicleRepositoryProvider);
        for (final v in oldVehicles) {
          try { await repo.addVehicle(Map<String, dynamic>.from(v)); } catch (_) {}
        }
        await box.delete(AppConstants.pendingVehiclesKey);
      }

      final List<dynamic> oldServices = box.get(AppConstants.pendingServicesKey, defaultValue: []);
      if (oldServices.isNotEmpty) {
        final repo = ref.read(serviceRepositoryProvider);
        for (final s in oldServices) {
          try { await repo.addServiceRecord(s['vehicleId'], Map<String, dynamic>.from(s['data'])); } catch (_) {}
        }
        await box.delete(AppConstants.pendingServicesKey);
      }

      debugPrint('✅ SYNC SERVICE: Synchronization completed');
    } catch (e) {
      debugPrint('❌ SYNC SERVICE: Critical error during sync: $e');
    } finally {
      state = state.copyWith(isSyncing: false);
    }
  }

  Future<void> _queueAction(Map<String, dynamic> action) async {
    final box = Hive.box(AppConstants.settingsBox);
    final List<dynamic> pending = box.get('pending_actions', defaultValue: []);
    pending.add(action);
    await box.put('pending_actions', pending);
    debugPrint('📥 SYNC SERVICE: Action ${action['type']} ${action['operation']} queued');
  }

  /// Unified queuing for all operations
  Future<void> queueVehicleAction(String operation, {int? id, Map<String, dynamic>? data}) async {
    await _queueAction({
      'type': 'vehicle',
      'operation': operation,
      'id': id,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  Future<void> queueServiceAction(String operation, int vehicleId, {int? id, Map<String, dynamic>? data}) async {
    await _queueAction({
      'type': 'service',
      'operation': operation,
      'parentId': vehicleId,
      'id': id,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Legacy methods for backward compatibility
  Future<void> queueVehicle(Map<String, dynamic> data) => queueVehicleAction('create', data: data);
  Future<void> queueService(int vehicleId, Map<String, dynamic> data) => queueServiceAction('create', vehicleId, data: data);
}

class SyncState {
  final bool isSyncing;
  SyncState({required this.isSyncing});

  SyncState copyWith({bool? isSyncing}) {
    return SyncState(isSyncing: isSyncing ?? this.isSyncing);
  }
}

final syncServiceProvider = NotifierProvider<SyncService, SyncState>(() {
  return SyncService();
});
