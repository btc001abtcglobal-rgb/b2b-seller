import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 32),
            _buildSection('Account', [
              _SettingItem(
                icon: Icons.phone_android,
                iconColor: AppColors.primary,
                title: 'Mobile & Email',
                subtitle: 'Update contact information',
                route: RouteNames.changeMobileEmail,
              ),
              _SettingItem(
                icon: Icons.lock,
                iconColor: const Color(0xFF8B5CF6),
                title: 'Password & PIN',
                subtitle: 'Change password and PIN',
                route: RouteNames.passwordPin,
              ),
            ]),
            const SizedBox(height: 24),
            _buildSection('Privacy & Security', [
              _SettingItem(
                icon: Icons.security,
                iconColor: AppColors.success,
                title: 'Privacy Settings',
                subtitle: 'Manage privacy and security',
                route: RouteNames.privacySecurity,
              ),
              _SettingItem(
                icon: Icons.description_outlined,
                iconColor: AppColors.textPrimary,
                title: 'Terms & Conditions',
                subtitle: 'Read our terms of service',
                route: RouteNames.termsConditions,
              ),
            ]),
            const SizedBox(height: 24),
            _buildSection('Support', [
              _SettingItem(
                icon: Icons.help_outline,
                iconColor: const Color(0xFFF59E0B),
                title: 'FAQ',
                subtitle: 'Frequently asked questions',
                route: RouteNames.faq,
              ),
              _SettingItem(
                icon: Icons.support_agent,
                iconColor: const Color(0xFF3B82F6),
                title: 'Help & Support',
                subtitle: 'Get help from our team',
                route: RouteNames.helpSupport,
              ),
            ]),
            const SizedBox(height: 24),
            _buildSection('About', [
              _SettingItem(
                icon: Icons.info_outline,
                iconColor: AppColors.textSecondary,
                title: 'About App',
                subtitle: 'Version 1.0.0',
                route: RouteNames.aboutApp,
              ),
            ]),
            const SizedBox(height: 32),
            _buildLogoutButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.welcomeGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                'AS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ABC Industrial Solutions',
                  style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  'abc@example.com',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<_SettingItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: AppColors.softShadow,
          ),
          child: Column(
            children: items.map((item) => _buildSettingTile(item)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingTile(_SettingItem item) {
    return Builder(
      builder: (context) => ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: item.iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(item.icon, color: item.iconColor, size: 24),
        ),
        title: Text(
          item.title,
          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          item.subtitle,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        trailing: item.route != null
            ? const Icon(Icons.arrow_forward_ios, size: 16)
            : null,
        onTap: item.route != null
            ? () => Navigator.pushNamed(context, item.route!)
            : null,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () =>
            Navigator.pushNamed(context, RouteNames.logoutDeactivate),
        icon: const Icon(Icons.logout),
        label: const Text('Logout'),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.error,
          side: BorderSide(color: AppColors.error),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}

class _SettingItem {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String? route;

  _SettingItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.route,
  });
}
