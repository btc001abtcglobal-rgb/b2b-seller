import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

class ProductStatusScreen extends StatelessWidget {
  const ProductStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Product Status',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildStatusItem(
              'Active',
              'Publicly visible and accepting enquiries.',
              Icons.check_circle_rounded,
              AppColors.success,
              true,
            ),
            _buildStatusItem(
              'Draft',
              'Visible only to you for further editing.',
              Icons.edit_document,
              AppColors.textTertiary,
              false,
            ),
            _buildStatusItem(
              'Out of Stock',
              'Visible but marked as unavailable.',
              Icons.remove_shopping_cart_rounded,
              AppColors.warning,
              false,
            ),
            _buildStatusItem(
              'Inactive/Hidden',
              'Not visible to any potential buyers.',
              Icons.visibility_off_rounded,
              AppColors.error,
              false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(
    String title,
    String sub,
    IconData icon,
    Color color,
    bool isSelected,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isSelected ? color.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected ? color : const Color(0xFFF1F5F9),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 24),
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
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sub,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (isSelected)
            Icon(Icons.check_circle_rounded, color: color, size: 24),
        ],
      ),
    );
  }
}
