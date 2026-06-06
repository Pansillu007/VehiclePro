import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../vehicles/data/models/vehicle_model.dart';
import '../../data/models/service_model.dart';
import '../../data/repositories/service_repository.dart';
import '../../providers/service_provider.dart';

class ServiceTimelineScreen extends ConsumerWidget {
  final VehicleModel vehicle;

  const ServiceTimelineScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync = ref.watch(serviceRecordsProvider(vehicle.id));
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Service History', style: TextStyle(fontSize: 18)),
            Text(
              '${vehicle.make} ${vehicle.model} • ${vehicle.licensePlate}',
              style: TextStyle(fontSize: 12, color: theme.textTheme.bodySmall?.color),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: recordsAsync.when(
            data: (records) => records.isEmpty 
              ? _buildEmptyState(context)
              : _buildTimelineList(records),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/vehicles/service-records/add', extra: vehicle),
        backgroundColor: AppColors.primaryBlue,
        icon: const Icon(Icons.add_chart_rounded, color: Colors.white),
        label: const Text('LOG SERVICE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildTimelineList(List<ServiceRecordModel> records) {
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: records.length,
      itemBuilder: (context, index) {
        final record = records[index];
        final isLast = index == records.length - 1;
        
        return IntrinsicHeight(
          child: Row(
            children: [
              _buildTimelineIndicator(context, isLast),
              const SizedBox(width: 20),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: _ServiceRecordCard(record: record, vehicleId: vehicle.id),
                ),
              ),
            ],
          ),
        );
      },
    ).animate().fadeIn().slideY(begin: 0.05);
  }

  Widget _buildTimelineIndicator(BuildContext context, bool isLast) {
    final primaryColor = Theme.of(context).primaryColor;
    return Column(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: primaryColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.4),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        if (!isLast)
          Expanded(
            child: Container(
              width: 2,
              color: primaryColor.withOpacity(0.2),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final hintColor = Theme.of(context).hintColor;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_toggle_off_rounded, size: 80, color: hintColor.withOpacity(0.3)),
          const SizedBox(height: 24),
          Text('No service records found', style: TextStyle(color: hintColor, fontSize: 18)),
        ],
      ),
    );
  }
}

class _ServiceRecordCard extends ConsumerWidget {
  final ServiceRecordModel record;
  final int vehicleId;

  const _ServiceRecordCard({required this.record, required this.vehicleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: theme.primaryColor.withOpacity(0.2)),
                  ),
                  child: Text(
                    record.serviceType.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: theme.primaryColor, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                DateFormat('MMM dd, yyyy').format(DateTime.parse(record.serviceDate)),
                style: TextStyle(color: theme.hintColor, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            record.description,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildSmallInfo(context, Icons.speed_rounded, '${record.mileage} KM')),
              const SizedBox(width: 16),
              Expanded(child: _buildSmallInfo(context, Icons.payments_outlined, '\$${record.cost.toStringAsFixed(2)}')),
            ],
          ),
          if (record.nextServiceDate != null) ...[
             const SizedBox(height: 16),
             Container(
               padding: const EdgeInsets.all(12),
               decoration: BoxDecoration(
                 color: theme.dividerColor.withOpacity(0.05),
                 borderRadius: BorderRadius.circular(12),
               ),
               child: Row(
                 children: [
                   const Icon(Icons.event_note_rounded, size: 16, color: AppColors.success),
                   const SizedBox(width: 8),
                   Text('Next Service:', style: TextStyle(color: theme.hintColor, fontSize: 12)),
                   const Spacer(),
                   Text(
                     DateFormat('MMM dd, yyyy').format(DateTime.parse(record.nextServiceDate!)),
                     style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 12),
                   ),
                 ],
               ),
             ),
          ],
        ],
      ),
    );
  }

  Widget _buildSmallInfo(BuildContext context, IconData icon, String label) {
    final hintColor = Theme.of(context).hintColor;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: hintColor),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label, 
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: hintColor, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
