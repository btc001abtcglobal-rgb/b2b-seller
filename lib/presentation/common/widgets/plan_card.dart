import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

class PlanCard extends StatelessWidget {
  final String name;
  final double price;
  final String billingCycle;
  final List<String> features;
  final bool isPopular;
  final bool isCurrent;
  final VoidCallback? onTap;
  final List<Color>? gradientColors;

  const PlanCard({
    super.key,
    required this.name,
    required this.price,
    required this.billingCycle,
    required this.features,
    this.isPopular = false,
    this.isCurrent = false,
    this.onTap,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final defaultGradient = _getDefaultGradient();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: isPopular
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ]
            : AppColors.softShadow,
      ),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors ?? defaultGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: isCurrent
                  ? Border.all(color: AppColors.success, width: 3)
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isPopular)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '⭐ MOST POPULAR',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ),
                if (isPopular) const SizedBox(height: 16),
                Text(
                  name,
                  style: AppTextStyles.h1.copyWith(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹',
                      style: AppTextStyles.h3.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      price == 0 ? '0' : price.toStringAsFixed(0),
                      style: AppTextStyles.h1.copyWith(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        '/$billingCycle',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ...features.map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.white.withValues(alpha: 0.9),
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            feature,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white.withValues(alpha: 0.95),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isCurrent ? null : onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _getPrimaryColor(),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                      disabledBackgroundColor: Colors.white.withValues(
                        alpha: 0.5,
                      ),
                    ),
                    child: Text(
                      isCurrent ? 'Current Plan' : 'Choose Plan',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isCurrent)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'ACTIVE',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<Color> _getDefaultGradient() {
    if (name.toLowerCase().contains('free')) {
      return [const Color(0xFF6B7280), const Color(0xFF9CA3AF)];
    } else if (name.toLowerCase().contains('basic')) {
      return [const Color(0xFF3B82F6), const Color(0xFF60A5FA)];
    } else if (name.toLowerCase().contains('pro')) {
      return [const Color(0xFF8B5CF6), const Color(0xFFA78BFA)];
    } else if (name.toLowerCase().contains('enterprise')) {
      return [const Color(0xFFF59E0B), const Color(0xFFFBBF24)];
    }
    return AppColors.welcomeGradient;
  }

  Color _getPrimaryColor() {
    if (name.toLowerCase().contains('free')) {
      return const Color(0xFF6B7280);
    } else if (name.toLowerCase().contains('basic')) {
      return const Color(0xFF3B82F6);
    } else if (name.toLowerCase().contains('pro')) {
      return const Color(0xFF8B5CF6);
    } else if (name.toLowerCase().contains('enterprise')) {
      return const Color(0xFFF59E0B);
    }
    return AppColors.primary;
  }
}
