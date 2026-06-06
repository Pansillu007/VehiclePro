import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_service.g.dart';

@riverpod
Stream<ConnectivityResult> connectivity(ConnectivityRef ref) {
  return Connectivity().onConnectivityChanged.map(
    (results) => results.isNotEmpty ? results.first : ConnectivityResult.none,
  );
}

@riverpod
String connectivityStatus(ConnectivityStatusRef ref) {
  final connectivityAsync = ref.watch(connectivityProvider);
  
  return connectivityAsync.when(
    data: (result) {
      switch (result) {
        case ConnectivityResult.wifi:
          return "WiFi";
        case ConnectivityResult.mobile:
          return "Mobile Data";
        case ConnectivityResult.none:
          return "Offline";
        default:
          return "Connected";
      }
    },
    error: (_, __) => "Unknown",
    loading: () => "Checking...",
  );
}

@riverpod
bool isOnline(IsOnlineRef ref) {
  final status = ref.watch(connectivityStatusProvider);
  return status != "Offline" && status != "Checking...";
}
