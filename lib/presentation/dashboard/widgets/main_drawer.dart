import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _DrawerItem(
                  icon: Icons.dashboard_rounded,
                  title: 'Dashboard',
                  onTap: () => _navigate(context, RouteNames.dashboard),
                ),
                _DrawerItem(
                  icon: Icons.inventory_2_rounded,
                  title: 'Products',
                  onTap: () => _navigate(context, RouteNames.productList),
                ),
                _DrawerItem(
                  icon: Icons.people_alt_rounded,
                  title: 'Leads',
                  onTap: () => _navigate(context, RouteNames.leadList),
                ),
                _DrawerItem(
                  icon: Icons.shopping_bag_rounded,
                  title: 'Orders',
                  onTap: () => _navigate(context, RouteNames.orderList),
                ),
                _DrawerItem(
                  icon: Icons.request_page_rounded,
                  title: 'RFQ Requests',
                  onTap: () => _navigate(context, RouteNames.rfqList),
                ),
                _DrawerItem(
                  icon: Icons.chat_bubble_rounded,
                  title: 'Chat',
                  onTap: () => _navigate(context, RouteNames.chatInbox),
                ),
                _DrawerItem(
                  icon: Icons.store_rounded,
                  title: 'Business Profile',
                  onTap: () => _navigate(context, RouteNames.viewProfile),
                ),
                // Conditional: Verification
                _DrawerItem(
                  icon: Icons.verified_user_rounded,
                  title: 'Verification',
                  onTap: () =>
                      _navigate(context, RouteNames.verificationStatus),
                ),
                _DrawerItem(
                  icon: Icons.card_membership_rounded,
                  title: 'Subscription',
                  onTap: () => _navigate(context, RouteNames.currentPlan),
                ),
                // Plan-based: Analytics
                _DrawerItem(
                  icon: Icons.bar_chart_rounded,
                  title: 'Analytics',
                  onTap: () =>
                      _navigate(context, RouteNames.analyticsDashboard),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Divider(height: 1),
                ),
                _DrawerItem(
                  icon: Icons.settings_rounded,
                  title: 'Settings',
                  onTap: () => _navigate(context, RouteNames.accountSettings),
                ),
                _DrawerItem(
                  icon: Icons.help_outline_rounded,
                  title: 'Help & Support',
                  onTap: () => _navigate(context, RouteNames.helpSupport),
                ),
              ],
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  void _navigate(BuildContext context, String routeName) {
    Navigator.pop(context);
    // Handle dashboard specially if needed, but simple push/pop is fine
    if (routeName == RouteNames.dashboard) {
      // If we are already on dashboard, maybe just pop (optional optimization)
    } else {
      Navigator.pushNamed(context, routeName);
    }
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
      decoration: BoxDecoration(
        color: const Color(0xFF1E40AF), // Deep Blue base
        gradient: LinearGradient(
          colors: [
            const Color(0xFF3B82F6), // Lighter Blue
            const Color(0xFF1E3A8A), // Darker Blue
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.business_rounded,
                size: 30,
                color: Color(0xFF1E3A8A),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Elite Seller',
                  style: AppTextStyles.h3.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Gold Plan',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          Navigator.pushNamed(context, RouteNames.logoutDeactivate);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Icon(Icons.logout_rounded, color: AppColors.error, size: 22),
              const SizedBox(width: 12),
              Text(
                'Logout',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary, size: 22),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      horizontalTitleGap: 4,
      onTap: onTap,
    );
  }
}
