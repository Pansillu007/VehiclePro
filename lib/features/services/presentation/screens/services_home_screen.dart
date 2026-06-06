import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../vehicles/providers/vehicle_provider.dart';
import '../../../vehicles/data/models/vehicle_model.dart';

class ServicesHomeScreen extends ConsumerWidget {
  const ServicesHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehiclesAsync = ref.watch(vehiclesProvider);
    final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Service Management'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => ref.invalidate(vehiclesProvider),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: vehiclesAsync.when(
          data: (vehicles) {
            if (vehicles.isEmpty) return _buildEmptyState(context);

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: vehicles.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      'Select a vehicle to view its service history or log a new service.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }
                final vehicle = vehicles[index - 1];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: InkWell(
                    onTap: () => context.push('/vehicles/service-records', extra: vehicle),
                    borderRadius: BorderRadius.circular(24),
                    child: _ServiceVehicleCard(vehicle: vehicle),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: AppColors.error))),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.directions_car_outlined, size: 80, color: Theme.of(context).hintColor.withOpacity(0.3)),
            const SizedBox(height: 24),
            Text(
              'No vehicles found',
              style: TextStyle(color: Theme.of(context).hintColor, fontSize: 18),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 200,
              child: GradientButton(
                text: 'ADD VEHICLE', 
                onPressed: () => context.push('/vehicles/add'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceVehicleCard extends StatelessWidget {
  final VehicleModel vehicle;

  const _ServiceVehicleCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    // Helper to fix localhost URL for Android emulator
    String? imageUrl = vehicle.imagePath;
    if (imageUrl != null && imageUrl.contains('127.0.0.1') && !kIsWeb) {
      imageUrl = imageUrl.replaceAll('127.0.0.1', '10.0.2.2');
    }

    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: imageUrl != null && imageUrl.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.directions_car_rounded, color: Theme.of(context).primaryColor),
                    ),
                  )
                : Icon(Icons.directions_car_rounded, color: Theme.of(context).primaryColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${vehicle.make} ${vehicle.model}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  vehicle.licensePlate,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Theme.of(context).hintColor),
        ],
      ),
    );
  }
}
