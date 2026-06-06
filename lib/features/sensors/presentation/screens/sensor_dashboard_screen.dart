import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vehicle_service_app/core/services/sensor_service.dart';
import 'package:vehicle_service_app/core/services/device_service.dart';
import 'package:vehicle_service_app/core/services/connectivity_service.dart';
import 'package:vehicle_service_app/core/services/light_service.dart';
import 'package:vehicle_service_app/core/services/fuel_service.dart';
import 'package:vehicle_service_app/core/theme/theme_provider.dart';
import 'package:vehicle_service_app/features/dashboard/providers/dashboard_provider.dart';

class SensorDashboardScreen extends ConsumerWidget {
  const SensorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsync = ref.watch(locationServiceProvider);
    final addressAsync = ref.watch(currentAddressProvider);
    final connectivityStatus = ref.watch(connectivityStatusProvider);
    final fuelStationsAsync = ref.watch(nearbyFuelStationsProvider);
    final luxAsync = ref.watch(lightSensorLuxProvider);
    // Explicitly watch the effective theme mode which returns ThemeMode
    final ThemeMode themeMode = ref.watch(effectiveThemeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sensor Dashboard'),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(locationServiceProvider);
          ref.invalidate(nearbyFuelStationsProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildConnectivityCard(connectivityStatus),
            const SizedBox(height: 16),
            _buildLocationCard(locationAsync, addressAsync),
            const SizedBox(height: 16),
            _buildLightSensorCard(luxAsync, themeMode, ref),
            const SizedBox(height: 16),
            const AccelerometerCard(),
            const SizedBox(height: 16),
            const GyroscopeCard(),
            const SizedBox(height: 16),
            _buildNearbyFuelStationsSection(fuelStationsAsync),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectivityCard(String status) {
    IconData icon;
    Color color;
    switch (status) {
      case 'WiFi':
        icon = Icons.wifi;
        color = Colors.green;
        break;
      case 'Mobile Data':
        icon = Icons.signal_cellular_alt;
        color = Colors.blue;
        break;
      case 'Offline':
        icon = Icons.wifi_off;
        color = Colors.red;
        break;
      default:
        icon = Icons.help_outline;
        color = Colors.grey;
    }

    return Card(
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: const Text('Connectivity Status'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(status, style: const TextStyle(fontWeight: FontWeight.bold)),
            if (status == 'Offline')
              const Text(
                'Data will sync when connection returns',
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard(AsyncValue locationAsync, AsyncValue<String> addressAsync) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.location_on, color: Colors.red),
                SizedBox(width: 8),
                Text('Current Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
            const SizedBox(height: 12),
            addressAsync.when(
              data: (address) => Text(address, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              loading: () => const LinearProgressIndicator(),
              error: (err, _) => Text('Error: $err', style: const TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLightSensorCard(AsyncValue<int> luxAsync, ThemeMode mode, WidgetRef ref) {
    final isSensorEnabled = ref.watch(sensorEnabledProvider);
    
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Adaptive Lighting', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Auto-switch theme based on ambient light'),
            secondary: Icon(
              isSensorEnabled ? Icons.brightness_auto : Icons.brightness_low,
              color: Colors.blue,
            ),
            value: isSensorEnabled,
            onChanged: (val) => ref.read(sensorEnabledProvider.notifier).toggle(val),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              mode == ThemeMode.dark ? Icons.nightlight_round : Icons.wb_sunny,
              color: mode == ThemeMode.dark ? Colors.amber : Colors.orange,
            ),
            title: Text('Ambient Light: ${luxAsync.value ?? 0} lux'),
            subtitle: Text('Current Mode: ${mode == ThemeMode.dark ? "Dark Mode" : "Light Mode"}'),
            enabled: isSensorEnabled,
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyFuelStationsSection(AsyncValue<List<FuelStation>> fuelStationsAsync) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text('Nearby Fuel Stations (5KM Radius)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        fuelStationsAsync.when(
          data: (stations) {
            if (stations.isEmpty) return const Card(child: ListTile(title: Text('No fuel stations found nearby')));
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: stations.length > 5 ? 5 : stations.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final station = stations[index];
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.local_gas_station, color: Colors.white),
                    ),
                    title: Text(station.name),
                    subtitle: Text('${station.distance.toStringAsFixed(2)} KM • ${station.address}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.directions, color: Colors.green),
                      onPressed: () async {
                        final url = 'https://www.google.com/maps/search/?api=1&query=${station.lat},${station.lon}';
                        if (await canLaunchUrl(Uri.parse(url))) {
                          await launchUrl(Uri.parse(url));
                        }
                      },
                    ),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Card(child: ListTile(title: Text('Error: $err'))),
        ),
      ],
    );
  }
}

class AccelerometerCard extends ConsumerWidget {
  const AccelerometerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accelStream = ref.watch(accelerometerProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Driving Safety', style: TextStyle(fontWeight: FontWeight.bold)),
            accelStream.when(
              data: (data) => Text(data.status, style: TextStyle(color: data.status.contains('Harsh') ? Colors.red : Colors.green, fontSize: 20, fontWeight: FontWeight.bold)),
              loading: () => const Text('Initializing...'),
              error: (err, _) => Text('Error: $err'),
            ),
          ],
        ),
      ),
    );
  }
}

class GyroscopeCard extends ConsumerWidget {
  const GyroscopeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gyroStream = ref.watch(gyroscopeProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Phone Mounting', style: TextStyle(fontWeight: FontWeight.bold)),
            gyroStream.when(
              data: (data) => Text(data.status, style: TextStyle(color: data.status.contains('Tilt') ? Colors.orange : Colors.green, fontSize: 18)),
              loading: () => const Text('Initializing...'),
              error: (err, _) => Text('Error: $err'),
            ),
          ],
        ),
      ),
    );
  }
}
