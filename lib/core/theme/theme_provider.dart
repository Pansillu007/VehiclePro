import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';
import '../services/light_service.dart';

enum AppThemeSettings { light, dark, auto }

/// Notifier to manage user's theme preference with Hive persistence
class AppThemeModeNotifier extends Notifier<AppThemeSettings> {
  late Box _box;

  @override
  AppThemeSettings build() {
    _box = Hive.box(AppConstants.settingsBox);
    final savedMode = _box.get(AppConstants.themeModeKey, defaultValue: 'auto');
    
    return AppThemeSettings.values.firstWhere(
      (e) => e.name == savedMode,
      orElse: () => AppThemeSettings.auto,
    );
  }

  void setTheme(AppThemeSettings setting) {
    state = setting;
    _box.put(AppConstants.themeModeKey, setting.name);
  }
}

final appThemeModeProvider = NotifierProvider<AppThemeModeNotifier, AppThemeSettings>(() {
  return AppThemeModeNotifier();
});

/// Provider that determines the ACTUAL theme to show based on:
/// 1. User manual selection
/// 2. Device time (Day/Night)
/// 3. Ambient light sensor (if enabled)
final effectiveThemeModeProvider = Provider<ThemeMode>((ref) {
  final setting = ref.watch(appThemeModeProvider);
  
  switch (setting) {
    case AppThemeSettings.light:
      return ThemeMode.light;
    case AppThemeSettings.dark:
      return ThemeMode.dark;
    case AppThemeSettings.auto:
      // If adaptive lighting is enabled, prioritize sensor data
      final isSensorEnabled = ref.watch(sensorEnabledProvider);
      if (isSensorEnabled) {
        final luxAsync = ref.watch(lightSensorLuxProvider);
        if (luxAsync.hasValue) {
          final lux = luxAsync.value!;
          // If sensor detects low light, prioritize it
          if (lux < 20) return ThemeMode.dark;
          if (lux > 100) return ThemeMode.light;
        }
      }
      
      // Default to system theme which follows the OS setting
      return ThemeMode.system;
  }
});
