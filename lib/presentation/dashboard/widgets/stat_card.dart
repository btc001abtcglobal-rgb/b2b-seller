import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String subtitle;
  final bool isAction;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.subtitle,
    this.isAction = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isAction ? iconColor : AppColors.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: isAction ? AppColors.activeShadow : AppColors.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon in tinted box (top-left)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isAction
                        ? Colors.white.withValues(alpha: 0.2)
                        : bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: isAction ? Colors.white : iconColor,
                    size: 22,
                  ),
                ),
                // Large value or Action Icon (top-right)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: isAction
                      ? const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 20,
                        )
                      : Text(
                          value,
                          style: AppTextStyles.h1.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w900,
                            fontSize: 22,
                            letterSpacing: -0.5,
                          ),
                        ),
                ),
              ],
            ),
            const Spacer(),
            // Title (bottom-left)
            Text(
              title,
              style: AppTextStyles.label.copyWith(
                color: isAction ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
            if (subtitle.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(
                  color: isAction
                      ? Colors.white.withValues(alpha: 0.8)
                      : AppColors.textTertiary,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
