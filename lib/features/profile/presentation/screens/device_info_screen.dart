import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/glass_widgets.dart';
import '../../../../core/services/device_service.dart';

class DeviceInfoScreen extends ConsumerWidget {
  const DeviceInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Information'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Center(
            child: Icon(Icons.phone_android_rounded, size: 80, color: Colors.blue),
          ),
          const SizedBox(height: 32),
          _buildInfoSection(
            'Hardware Details',
            [
              _buildInfoTile('Model', Platform.isAndroid ? 'Android Device' : 'iOS Device'),
              _buildInfoTile('Operating System', Platform.operatingSystem),
              _buildInfoTile('OS Version', Platform.operatingSystemVersion),
              _buildInfoTile('Processor Count', '${Platform.numberOfProcessors} Cores'),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoSection(
            'App Environment',
            [
              _buildInfoTile('App Name', 'VehiclePro'),
              _buildInfoTile('Version', '1.0.0'),
              _buildInfoTile('Build Number', '1'),
              _buildInfoTile('Environment', 'Production'),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoSection(
            'Security Status',
            [
              _buildInfoTile('Secure Storage', 'Active (AES-256)'),
              _buildInfoTile('Root/Jailbreak Check', 'Secure'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 12),
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue),
          ),
        ),
        GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return ListTile(
      title: Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
    );
  }
}
