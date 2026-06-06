import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/services/device_service.dart';
import '../../../notifications/providers/notification_provider.dart';
import '../../providers/dashboard_provider.dart';
import '../../../external_data/providers/external_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);
    final addressAsync = ref.watch(currentAddressProvider);
    final weatherAsync = ref.watch(drivingWeatherProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context, ref),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      
                      _buildQuickStats(context, statsAsync),

                      const SizedBox(height: 24),
                      _buildSectionTitle(context, 'Current Location'),
                      const SizedBox(height: 12),
                      _buildLocationCard(context, ref, addressAsync),

                      const SizedBox(height: 24),
                      _buildSectionTitle(context, 'Driving Advice'),
                      const SizedBox(height: 12),
                      _buildWeatherAdvice(context, weatherAsync),

                      const SizedBox(height: 32),
                      _buildSectionTitle(context, 'Active Fleet Health'),

                      const SizedBox(height: 16),
                      _buildHealthChart(context),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationCard(BuildContext context, WidgetRef ref, AsyncValue<String> addressAsync) {
    return addressAsync.when(
      data: (address) => GlassCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on_rounded,
                color: AppColors.success,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'You are in',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.refresh_rounded, size: 20),
              onPressed: () => ref.invalidate(locationServiceProvider),
            ),
          ],
        ),
      ),
      loading: () => const GlassCard(
        height: 80, 
        child: Center(child: CircularProgressIndicator())
      ),
      error: (e, _) => GlassCard(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.location_off_rounded, color: Colors.orange),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Location disabled or unavailable',
                style: TextStyle(color: Theme.of(context).hintColor),
              ),
            ),
            TextButton(
              onPressed: () => ref.invalidate(locationServiceProvider),
              child: const Text('RETRY'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherAdvice(BuildContext context, AsyncValue weatherAsync) {
    return weatherAsync.when(
      data: (weather) => InkWell(
        onTap: () => _showWeatherDetails(context, weather),
        borderRadius: BorderRadius.circular(24),
        child: GlassCard(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getWeatherIcon(weather.description),
                  color: Theme.of(context).primaryColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${weather.temperature.toStringAsFixed(1)}°C • ${weather.description}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      weather.drivingAdvice,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(Icons.info_outline_rounded, size: 20, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
      loading: () => const GlassCard(height: 80, child: Center(child: CircularProgressIndicator())),
      error: (e, _) => GlassCard(
        height: 80, 
        child: Center(child: Text('Connect for driving advice', style: TextStyle(color: Theme.of(context).hintColor)))
      ),
    );
  }

  void _showWeatherDetails(BuildContext context, dynamic weather) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: const Text('Local Road Conditions', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDetailRow(context, Icons.thermostat, 'Temperature', '${weather.temperature}°C'),
            _buildDetailRow(context, Icons.air, 'Wind Speed', '${weather.windSpeed} km/h'),
            _buildDetailRow(context, Icons.cloud_outlined, 'Condition', weather.description),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).primaryColor),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String desc) {
    final d = desc.toLowerCase();
    if (d.contains('clear')) return Icons.wb_sunny_rounded;
    if (d.contains('rain')) return Icons.umbrella_rounded;
    if (d.contains('cloud')) return Icons.wb_cloudy_rounded;
    if (d.contains('snow')) return Icons.ac_unit_rounded;
    return Icons.cloud_queue_rounded;
  }

  Widget _buildAppBar(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;
    final notificationsAsync = ref.watch(notificationsProvider);
    final unreadCount = notificationsAsync.maybeWhen(
      data: (list) => list.where((n) => !n.isRead).length,
      orElse: () => 0,
    );

    return SliverAppBar(
      expandedHeight: isLandscape ? 80 : 140,
      floating: true,
      pinned: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        centerTitle: false,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const AppLogo(size: 32),
            const SizedBox(width: 12),
            Text(
              'VehiclePro',
              style: TextStyle(
                color: theme.textTheme.displayLarge?.color,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                fontSize: 18,
              ),
            ),
          ],
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                theme.primaryColor.withOpacity(0.1),
                theme.scaffoldBackgroundColor,
              ],
            ),
          ),
        ),
      ),
      actions: [
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.notifications_none_rounded, color: theme.primaryColor, size: 22),
              ),
              onPressed: () => context.push('/notifications'),
            ),
            if (unreadCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    unreadCount > 9 ? '9+' : unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildQuickStats(BuildContext context, AsyncValue statsAsync) {
    final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;
    final crossAxisCount = Responsive.getGridColumns(context, mobile: 2, tablet: 4, desktop: 4);
    
    // Use fixed extent in landscape to avoid height calculations based on width
    final double? extent = isLandscape ? 100 : null;
    final double ratio = isLandscape ? 1.0 : (Responsive.isMobile(context) ? 1.1 : 2.0);

    return statsAsync.when(
      data: (stats) => GridView.count(
        crossAxisCount: crossAxisCount,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: extent == null ? ratio : (MediaQuery.sizeOf(context).width / crossAxisCount / extent),
        children: [
          _buildStatCard(context, 'Vehicles', stats.totalVehicles.toString(), Icons.directions_car_rounded, AppColors.primaryBlue),
          _buildStatCard(context, 'Reminders', stats.pendingReminders.toString(), Icons.notifications_active_rounded, AppColors.accentViolet),
          _buildStatCard(context, 'Services', stats.totalServiceRecords.toString(), Icons.build_circle_rounded, AppColors.cyanAccent),
          _buildStatCard(context, 'Expenses', '\$${stats.maintenanceCost.toStringAsFixed(0)}', Icons.payments_rounded, AppColors.success),
        ],
      ),
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.error.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline_rounded, color: AppColors.error),
              const SizedBox(height: 8),
              Text('Failed to load stats', style: TextStyle(color: AppColors.error)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon, Color color) {
    final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;
    
    return GlassCard(
      padding: EdgeInsets.all(isLandscape ? 8 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: isLandscape ? 16 : 20),
              if (isLandscape) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: isLandscape ? 4 : 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: isLandscape ? 16 : 18,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          if (!isLandscape)
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
            ),
        ],
      ),
    ).animate().fadeIn().scale(delay: 100.ms, curve: Curves.easeOutBack);
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18, 
        fontWeight: FontWeight.bold, 
        color: Theme.of(context).textTheme.titleLarge?.color,
      ),
    );
  }

  Widget _buildHealthChart(BuildContext context) {
    return GlassCard(
      height: 180,
      width: double.infinity,
      child: Center(
        child: Text(
          'Health Analytics Chart', 
          style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color),
        ),
      ),
    ).animate().fadeIn(delay: 300.ms);
  }
}
