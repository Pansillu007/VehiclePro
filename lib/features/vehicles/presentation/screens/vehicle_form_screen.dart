import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/repositories/vehicle_repository.dart';
import '../../providers/vehicle_provider.dart';

class VehicleFormScreen extends ConsumerStatefulWidget {
  final VehicleModel? vehicle;

  const VehicleFormScreen({super.key, this.vehicle});

  @override
  ConsumerState<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends ConsumerState<VehicleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _makeController;
  late TextEditingController _modelController;
  late TextEditingController _yearController;
  late TextEditingController _licensePlateController;
  late TextEditingController _mileageController;
  late TextEditingController _colorController;
  bool _isLoading = false;
  File? _imageFile;
  final _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  @override
  void initState() {
    super.initState();
    _makeController = TextEditingController(text: widget.vehicle?.make ?? '');
    _modelController = TextEditingController(text: widget.vehicle?.model ?? '');
    _yearController = TextEditingController(
      text: widget.vehicle?.year.toString() ?? '',
    );
    _licensePlateController = TextEditingController(text: widget.vehicle?.licensePlate ?? '');
    _mileageController = TextEditingController(text: widget.vehicle?.mileage.toString() ?? '');
    _colorController = TextEditingController(text: widget.vehicle?.color ?? '');
  }

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _licensePlateController.dispose();
    _mileageController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final Map<String, dynamic> vehicleData = {
        'make': _makeController.text.trim(),
        'model': _modelController.text.trim(),
        'year': int.tryParse(_yearController.text.trim()) ?? 0,
        'number_plate': _licensePlateController.text.trim(),
        'fuel_type': 'Petrol',
        'mileage': int.tryParse(_mileageController.text.trim()) ?? 0,
        'color': _colorController.text.trim(),
      };

      if (widget.vehicle == null) {
        await ref.read(vehicleRepositoryProvider).addVehicle(vehicleData);
      } else {
        await ref.read(vehicleRepositoryProvider).updateVehicle(widget.vehicle!.id, vehicleData);
      }

      ref.invalidate(vehiclesProvider);
      if (mounted) {
        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Vehicle ${widget.vehicle == null ? 'added' : 'updated'} successfully')),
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
    final isEdit = widget.vehicle != null;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Vehicle' : 'Add New Vehicle'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 24,
                vertical: 24,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildImagePlaceholder(size),
                    const SizedBox(height: 32),
                    GlassCard(
                      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
                      child: Column(
                        children: [
                          _buildTextField(
                            controller: _makeController,
                            label: 'Make',
                            hint: 'e.g., Toyota, BMW',
                            icon: Icons.business_rounded,
                            textInputAction: TextInputAction.next,
                            validator: (v) => v!.isEmpty ? 'Please enter make' : null,
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _modelController,
                            label: 'Model',
                            hint: 'e.g., Camry, X5',
                            icon: Icons.model_training_rounded,
                            textInputAction: TextInputAction.next,
                            validator: (v) => v!.isEmpty ? 'Please enter model' : null,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  controller: _yearController,
                                  label: 'Year',
                                  hint: '2023',
                                  icon: Icons.calendar_today_rounded,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.next,
                                  validator: (v) {
                                    if (v == null || v.isEmpty) return 'Required';
                                    final year = int.tryParse(v);
                                    if (year == null || year < 1900 || year > DateTime.now().year + 1) {
                                      return 'Invalid';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildTextField(
                                  controller: _licensePlateController,
                                  label: 'Plate',
                                  hint: 'ABC-123',
                                  icon: Icons.badge_rounded,
                                  textInputAction: TextInputAction.next,
                                  validator: (v) => v!.isEmpty ? 'Required' : null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  controller: _mileageController,
                                  label: 'Mileage',
                                  hint: 'KM',
                                  icon: Icons.speed_rounded,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.next,
                                  validator: (v) => v!.isEmpty ? 'Required' : null,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildTextField(
                                  controller: _colorController,
                                  label: 'Color',
                                  hint: 'Black',
                                  icon: Icons.palette_rounded,
                                  textInputAction: TextInputAction.done,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                          GradientButton(
                            text: isEdit ? 'UPDATE VEHICLE' : 'SAVE VEHICLE',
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

  Widget _buildImagePlaceholder(Size size) {
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    String? imageUrl = widget.vehicle?.imagePath;
    if (imageUrl != null && imageUrl.contains('127.0.0.1') && !kIsWeb) {
      imageUrl = imageUrl.replaceAll('127.0.0.1', '10.0.2.2');
    }

    final placeholderHeight = isLandscape ? 120.0 : (size.height * 0.2).clamp(150.0, 220.0);

    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: double.infinity,
        height: placeholderHeight,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.1)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: _imageFile != null
              ? Image.file(_imageFile!, fit: BoxFit.cover)
              : (imageUrl != null && imageUrl.isNotEmpty)
                  ? Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _buildUploadPrompt(),
                    )
                  : _buildUploadPrompt(),
        ),
      ),
    );
  }

  Widget _buildUploadPrompt() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.add_a_photo_rounded, 
            size: 40, color: Theme.of(context).primaryColor.withOpacity(0.5)),
        const SizedBox(height: 12),
        Text(
          'Upload Vehicle Photo',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            prefixIcon: Icon(icon, size: 20),
          ),
        ),
      ],
    );
  }
}
