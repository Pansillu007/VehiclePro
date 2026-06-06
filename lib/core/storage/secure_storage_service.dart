import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Shared secure storage with web-compatible options.
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    webOptions: WebOptions(
      dbName: 'VehicleProSecureStorage',
      publicKey: 'VehicleProSecureKey',
    ),
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
});
