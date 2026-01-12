import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final String? trend;
  final bool? isTrendPositive;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
    this.trend,
    this.isTrendPositive,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor =
        backgroundColor ?? AppColors.primary.withValues(alpha: 0.05);
    final icColor = iconColor ?? AppColors.primary;

    return Container(
      padding: const EdgeInsets.all(12), // Reduced from 20
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10), // Reduced from 12
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: icColor, size: 20), // Reduced from 24
              ),
              if (trend != null)
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6, // Reduced from 8
                      vertical: 2, // Reduced from 4
                    ),
                    decoration: BoxDecoration(
                      color: (isTrendPositive ?? true)
                          ? AppColors.success.withValues(alpha: 0.1)
                          : AppColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          (isTrendPositive ?? true)
                              ? Icons.trending_up
                              : Icons.trending_down,
                          size: 10, // Reduced from 12
                          color: (isTrendPositive ?? true)
                              ? AppColors.success
                              : AppColors.error,
                        ),
                        const SizedBox(width: 2), // Reduced from 4
                        Flexible(
                          child: Text(
                            trend!,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: (isTrendPositive ?? true)
                                  ? AppColors.success
                                  : AppColors.error,
                              fontWeight: FontWeight.w900,
                              fontSize: 9, // Reduced from 10
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8), // Reduced from 10
          Text(
            title,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 10, // Reduced from 11
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2), // Reduced from 4
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: AppTextStyles.h1.copyWith(
                fontSize: 20, // Reduced from 24
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2), // Reduced from 4
            Text(
              subtitle!,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textTertiary,
                fontSize: 9, // Reduced from 10
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}
