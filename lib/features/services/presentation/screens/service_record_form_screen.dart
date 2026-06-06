import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../vehicles/data/models/vehicle_model.dart';
import '../../../vehicles/providers/vehicle_provider.dart';
import '../../data/repositories/service_repository.dart';
import '../../providers/service_provider.dart';
import '../../../dashboard/providers/dashboard_provider.dart';

class ServiceRecordFormScreen extends ConsumerStatefulWidget {
  final VehicleModel vehicle;

  const ServiceRecordFormScreen({super.key, required this.vehicle});

  @override
  ConsumerState<ServiceRecordFormScreen> createState() => _ServiceRecordFormScreenState();
}

class _ServiceRecordFormScreenState extends ConsumerState<ServiceRecordFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _typeController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _costController = TextEditingController();
  final _mileageController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  DateTime? _nextServiceDate;
  bool _isLoading = false;

  @override
  void dispose() {
    _typeController.dispose();
    _descriptionController.dispose();
    _costController.dispose();
    _mileageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final data = {
        'service_provider': 'Mobile App',
        'service_type': _typeController.text.trim(),
        'description': _descriptionController.text.trim(),
        'cost': double.tryParse(_costController.text.trim()) ?? 0.0,
        'mileage': int.tryParse(_mileageController.text.trim()) ?? 0,
        'service_date': DateFormat('yyyy-MM-dd').format(_selectedDate),
        if (_nextServiceDate != null)
          'next_service_date': DateFormat('yyyy-MM-dd').format(_nextServiceDate!),
      };

      await ref.read(serviceRepositoryProvider).addServiceRecord(widget.vehicle.id, data);
      
      // Refresh the service records list, vehicles list (to update service count), and dashboard stats
      ref.invalidate(serviceRecordsProvider(widget.vehicle.id));
      ref.invalidate(vehiclesProvider);
      ref.invalidate(dashboardStatsProvider);
      
      if (mounted) {
        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Service record added successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('New Service Record'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlassCard(
                      child: Column(
                        children: [
                          _buildTextField(
                            controller: _typeController,
                            label: 'Service Type',
                            hint: 'e.g., Oil Change, Engine Check',
                            icon: Icons.category_rounded,
                            validator: (v) => v!.isEmpty ? 'Enter type' : null,
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _descriptionController,
                            label: 'Description',
                            hint: 'Details of the service performed',
                            icon: Icons.description_rounded,
                            maxLines: isLandscape ? 1 : 3,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  controller: _costController,
                                  label: 'Cost (\$)',
                                  hint: '0.00',
                                  icon: Icons.attach_money_rounded,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildTextField(
                                  controller: _mileageController,
                                  label: 'Current Mileage',
                                  hint: '0',
                                  icon: Icons.speed_rounded,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          if (isLandscape)
                            Row(
                              children: [
                                Expanded(
                                  child: _buildDatePicker(
                                    label: 'Service Date',
                                    date: _selectedDate,
                                    onTap: () => _selectDate(context, true),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildDatePicker(
                                    label: 'Next Reminder',
                                    date: _nextServiceDate,
                                    onTap: () => _selectDate(context, false),
                                    isOptional: true,
                                  ),
                                ),
                              ],
                            )
                          else ...[
                            _buildDatePicker(
                              label: 'Service Date',
                              date: _selectedDate,
                              onTap: () => _selectDate(context, true),
                            ),
                            const SizedBox(height: 16),
                            _buildDatePicker(
                              label: 'Next Service Reminder',
                              date: _nextServiceDate,
                              onTap: () => _selectDate(context, false),
                              isOptional: true,
                            ),
                          ],
                          const SizedBox(height: 40),
                          GradientButton(
                            text: 'SAVE RECORD',
                            isLoading: _isLoading,
                            onPressed: _handleSubmit,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: theme.hintColor, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: theme.hintColor, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker({required String label, DateTime? date, required VoidCallback onTap, bool isOptional = false}) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: theme.hintColor, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_month_rounded, color: theme.hintColor, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    date == null ? 'Select Date' : DateFormat('MMM dd, yyyy').format(date),
                    style: TextStyle(color: date == null ? theme.hintColor : theme.textTheme.bodyLarge?.color),
                  ),
                ),
                if (isOptional && date != null) ...[
                  IconButton(
                    icon: const Icon(Icons.close, size: 16, color: AppColors.error),
                    onPressed: () => setState(() => _nextServiceDate = null),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context, bool isServiceDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isServiceDate ? _selectedDate : (_nextServiceDate ?? DateTime.now().add(const Duration(days: 90))),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isServiceDate) {
          _selectedDate = picked;
        } else {
          _nextServiceDate = picked;
        }
      });
    }
  }
}
