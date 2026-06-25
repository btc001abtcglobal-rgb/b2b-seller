import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../business_profile/providers/business_provider.dart';

class ProfileCompletionScreen extends StatelessWidget {
  const ProfileCompletionScreen({super.key});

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
          'Complete Your Profile',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) {
          final business = viewModel.business;
          final completionPercentage =
              business?.profileCompletionPercentage ?? 0;

          final List<Map<String, dynamic>> steps = [
            {
              'title': 'Basic Information',
              'description': 'Add business name, type, and description',
              'isCompleted':
                  business?.name != null && business!.name.isNotEmpty,
              'route': RouteNames.editProfile,
              'icon': Icons.business,
            },
            {
              'title': 'Upload Logo & Banner',
              'description': 'Add your business logo and banner image',
              'isCompleted':
                  business?.logoUrl != null && business?.bannerUrl != null,
              'route': RouteNames.uploadLogoBanner,
              'icon': Icons.image,
            },
            {
              'title': 'Business Verification',
              'description': 'Upload GST, PAN, and other documents',
              'isCompleted': business?.taxId != null,
              'route': RouteNames.businessDetails,
              'icon': Icons.verified_user,
            },
            {
              'title': 'Contact Details',
              'description': 'Add phone, email and address',
              'isCompleted': business?.phone != null && business?.email != null,
              'route': RouteNames.workingHoursContact,
              'icon': Icons.contact_phone,
            },
            {
              'title': 'Working Hours',
              'description': 'Set your business working hours',
              'isCompleted':
                  business?.workingHours != null &&
                  business!.workingHours!.isNotEmpty,
              'route': RouteNames.workingHoursContact,
              'icon': Icons.access_time,
            },
            {
              'title': 'Certifications',
              'description': 'Add business certifications and awards',
              'isCompleted':
                  business?.certifications != null &&
                  business!.certifications!.isNotEmpty,
              'route': RouteNames.descriptionCertification,
              'icon': Icons.workspace_premium,
            },
          ];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildProgressCard(completionPercentage),
                const SizedBox(height: 24),
                _buildBenefitsCard(),
                const SizedBox(height: 24),
                ...steps.map((step) => _buildStepCard(context, step)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressCard(int percentage) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.welcomeGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Profile Completion',
                style: AppTextStyles.h3.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '$percentage%',
                style: AppTextStyles.h2.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.white.withValues(alpha: 0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Complete your profile to get 3x more leads!',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star, color: AppColors.success),
              const SizedBox(width: 8),
              Text(
                'Benefits of Complete Profile',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildBenefitItem('Get 3x more buyer enquiries'),
          _buildBenefitItem('Appear higher in search results'),
          _buildBenefitItem('Build trust with verified badge'),
          _buildBenefitItem('Access premium features'),
        ],
      ),
    );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: AppColors.success, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(BuildContext context, Map<String, dynamic> step) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.softShadow,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: step['isCompleted']
                ? AppColors.success.withValues(alpha: 0.1)
                : AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            step['isCompleted'] ? Icons.check_circle : step['icon'],
            color: step['isCompleted'] ? AppColors.success : AppColors.primary,
            size: 24,
          ),
        ),
        title: Text(
          step['title'],
          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w900),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            step['description'],
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        trailing: step['isCompleted']
            ? null
            : ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, step['route']),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Complete',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
                ),
              ),
      ),
    );
  }
}
