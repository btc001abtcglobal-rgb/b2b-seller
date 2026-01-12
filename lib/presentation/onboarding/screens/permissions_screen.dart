import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  final Map<String, bool> _permissions = {
    'camera': false,
    'storage': false,
    'notifications': false,
    'location': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => _skipPermissions(),
            child: const Text('Skip for Now'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'App Permissions',
              style: AppTextStyles.h1.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              'We need a few permissions to provide you the best experience',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            _buildPermissionCard(
              'camera',
              'Camera',
              'Take photos of products and documents',
              Icons.camera_alt,
              AppColors.primary,
            ),
            _buildPermissionCard(
              'storage',
              'Storage',
              'Save and access product images',
              Icons.folder,
              const Color(0xFF8B5CF6),
            ),
            _buildPermissionCard(
              'notifications',
              'Notifications',
              'Get updates about leads and messages',
              Icons.notifications,
              const Color(0xFFF59E0B),
            ),
            _buildPermissionCard(
              'location',
              'Location',
              'Show your business location to buyers',
              Icons.location_on,
              AppColors.success,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildPermissionCard(
    String key,
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    final isGranted = _permissions[key] ?? false;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
        border: Border.all(
          color: isGranted ? color.withValues(alpha: 0.3) : Colors.transparent,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () => _requestPermission(key),
            style: ElevatedButton.styleFrom(
              backgroundColor: isGranted ? AppColors.success : color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              isGranted ? 'Granted' : 'Allow',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final allGranted = _permissions.values.every((granted) => granted);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: allGranted ? () => _continue() : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            disabledBackgroundColor: AppColors.textTertiary,
          ),
          child: Text(
            allGranted ? 'Continue' : 'Grant All Permissions',
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _requestPermission(String key) {
    setState(() {
      _permissions[key] = true;
    });
    // In real app, request actual permission here
  }

  void _skipPermissions() {
    Navigator.pushReplacementNamed(context, RouteNames.dashboard);
  }

  void _continue() {
    Navigator.pushReplacementNamed(context, RouteNames.dashboard);
  }
}
