import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../data/models/vehicle_model.dart';
import '../../providers/vehicle_provider.dart';

class VehicleListScreen extends ConsumerStatefulWidget {
  const VehicleListScreen({super.key});

  @override
  ConsumerState<VehicleListScreen> createState() => _VehicleListScreenState();
}

class _VehicleListScreenState extends ConsumerState<VehicleListScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vehiclesAsync = ref.watch(vehiclesProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text('My Vehicles'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => ref.invalidate(vehiclesProvider),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search by make or model...',
                prefixIcon: Icon(Icons.search_rounded, color: Theme.of(context).hintColor),
                suffixIcon: _searchQuery.isNotEmpty 
                  ? IconButton(icon: const Icon(Icons.close), onPressed: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    })
                  : null,
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => ref.invalidate(vehiclesProvider),
              color: AppColors.primaryBlue,
              child: vehiclesAsync.when(
                data: (vehicles) {
                  final filtered = vehicles.where((v) => 
                    v.make.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                    v.model.toLowerCase().contains(_searchQuery.toLowerCase())
                  ).toList();

                  if (filtered.isEmpty) return _buildEmptyState(context);

                  final crossAxisCount = Responsive.getGridColumns(context, mobile: 1, tablet: 2, desktop: 3);
                  final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;

                  if (crossAxisCount > 1) {
                    return GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 0,
                        mainAxisExtent: isLandscape ? 120 : 140, // Reduced height in landscape
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final vehicle = filtered[index];
                        return InkWell(
                          onTap: () => context.push('/vehicles/detail', extra: vehicle),
                          borderRadius: BorderRadius.circular(24),
                          child: _VehicleCard(vehicle: vehicle),
                        );
                      },
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final vehicle = filtered[index];
                      return InkWell(
                        onTap: () => context.push('/vehicles/detail', extra: vehicle),
                        borderRadius: BorderRadius.circular(24),
                        child: _VehicleCard(vehicle: vehicle),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/vehicles/add'),
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(Icons.add, color: Colors.white),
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
              _searchQuery.isEmpty ? 'No vehicles added yet' : 'No matches found',
              style: TextStyle(color: Theme.of(context).hintColor, fontSize: 18),
            ),
            const SizedBox(height: 32),
            if (_searchQuery.isEmpty)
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

class _VehicleCard extends StatelessWidget {
  final VehicleModel vehicle;

  const _VehicleCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;
    
    // Helper to fix localhost URL for Android emulator
    String? imageUrl = vehicle.imagePath;
    if (imageUrl != null && imageUrl.contains('127.0.0.1') && !kIsWeb) {
      imageUrl = imageUrl.replaceAll('127.0.0.1', '10.0.2.2');
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isVerySmall = constraints.maxWidth < 300 || isLandscape;
        
        return Padding(
          padding: EdgeInsets.only(bottom: isLandscape ? 8 : 16),
          child: GlassCard(
            padding: EdgeInsets.all(isLandscape ? 12 : 20), // Reduced internal padding
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Hero(
                  tag: 'vehicle_image_${vehicle.id}',
                  child: Container(
                    width: isLandscape ? 60 : (isVerySmall ? 60 : 80),
                    height: isLandscape ? 60 : (isVerySmall ? 60 : 80),
                    decoration: BoxDecoration(
                      color: Theme.of(context).dividerColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: imageUrl != null && imageUrl.isNotEmpty
                          ? Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.directions_car_rounded,
                                    color: Theme.of(context).disabledColor, size: isVerySmall ? 24 : 32);
                              },
                            )
                          : Icon(Icons.directions_car_rounded,
                              color: Theme.of(context).disabledColor, size: isVerySmall ? 24 : 32),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${vehicle.make} ${vehicle.model}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: isLandscape ? 14 : (isVerySmall ? 14 : 16),
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        vehicle.licensePlate,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: isLandscape ? 10 : (isVerySmall ? 10 : 12),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (!isLandscape) const SizedBox(height: 6),
                      Wrap(
                        spacing: 12,
                        runSpacing: 4,
                        children: [
                          _buildSmallInfo(context, Icons.speed_rounded, '${vehicle.mileage} km', isVerySmall),
                          _buildSmallInfo(context, Icons.build_circle_outlined, '${vehicle.serviceRecordsCount ?? 0} services', isVerySmall),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 12, color: Theme.of(context).disabledColor),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildSmallInfo(BuildContext context, IconData icon, String label, bool isVerySmall) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: isVerySmall ? 10 : 12, color: Theme.of(context).disabledColor),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Theme.of(context).disabledColor, fontSize: isVerySmall ? 9 : 11),
          ),
        ),
      ],
    );
  }
}
