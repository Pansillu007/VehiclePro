class AppConstants {
  static const String appName = 'VehiclePro';
  static const String baseUrl = 'http://13.60.234.93/api';
  
  /// Android Client ID (from your JSON file)
  static const String googleClientId =
      '408401618538-j8l9hpsdjcohipkej06eba8esadt0qjl.apps.googleusercontent.com';

  /// Web OAuth client ID (REQUIRED for backend id_token validation).
  static const String googleServerClientId = '408401618538-948al684ljugv0jn2rqv946ekioosem2.apps.googleusercontent.com';

  /// Google Maps API Key for Nearby Places
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY_HERE';

  // Storage Keys
  static const String tokenKey = 'secure_token_key';
  static const String userKey = 'cached_user_key';
  static const String themeModeKey = 'theme_mode_key';
  static const String sensorEnabledKey = 'sensor_enabled_key';
  
  // Hive Box Names
  static const String vehicleBox = 'vehicle_sync_box';
  static const String serviceBox = 'service_sync_box';
  static const String servicesBox = 'services_box';
  static const String statsBox = 'stats_sync_box';
  static const String settingsBox = 'settings_box';
  static const String notificationBox = 'notification_box';
  
  // Sync Status
  static const String pendingVehiclesKey = 'pending_vehicles';
  static const String pendingServicesKey = 'pending_services';
}
