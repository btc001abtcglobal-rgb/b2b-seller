import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

class QuickActionGrid extends StatelessWidget {
  final bool isFreePlan;

  const QuickActionGrid({super.key, this.isFreePlan = true});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.4,
      children: [
        _buildActionCard(
          context,
          'Add Product',
          Icons.add_box_rounded,
          AppColors.primary,
        ),
        _buildActionCard(
          context,
          'Promote Business',
          Icons.campaign_rounded,
          AppColors.success,
        ),
        _buildActionCard(
          context,
          'Ask AI',
          Icons.auto_awesome_rounded,
          AppColors.accent,
        ),
        _buildActionCard(
          context,
          isFreePlan ? 'Upgrade to Get More Leads' : 'View Plan Benefits',
          isFreePlan ? Icons.stars_rounded : Icons.verified_user_rounded,
          AppColors.warning,
          isUpgrade: isFreePlan,
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color, {
    bool isUpgrade = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isUpgrade ? color : AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isUpgrade ? AppColors.activeShadow : AppColors.softShadow,
      ),
      child: InkWell(
        onTap: () {
          if (title == 'Add Product') {
            Navigator.pushNamed(context, RouteNames.addProductBasic);
          } else if (title == 'Promote Business') {
            Navigator.pushNamed(context, RouteNames.analyticsDashboard);
          } else if (title == 'Ask AI') {
            Navigator.pushNamed(context, RouteNames.helpSupport);
          } else if (title.contains('Upgrade') || title.contains('Plan')) {
            Navigator.pushNamed(context, RouteNames.upgradePlan);
          }
        },
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isUpgrade
                      ? Colors.white.withValues(alpha: 0.2)
                      : color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: isUpgrade ? Colors.white : color,
                  size: 20,
                ),
              ),
              const Spacer(),
              Text(
                title,
                style: AppTextStyles.label.copyWith(
                  color: isUpgrade ? Colors.white : AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
