import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final List<Map<String, dynamic>> _announcements = [
    {
      'type': 'update',
      'title': 'New Feature: Analytics Dashboard',
      'description':
          'Track your business performance with our new analytics dashboard. Get insights on leads, conversions, and more.',
      'date': '2 days ago',
      'icon': Icons.analytics,
      'color': AppColors.primary,
      'isNew': true,
    },
    {
      'type': 'promotion',
      'title': 'Limited Time Offer: 20% Off Premium',
      'description':
          'Upgrade to Premium plan and get 20% off for the first 3 months. Offer valid till end of month.',
      'date': '5 days ago',
      'icon': Icons.local_offer,
      'color': const Color(0xFFF59E0B),
      'isNew': true,
    },
    {
      'type': 'maintenance',
      'title': 'Scheduled Maintenance',
      'description':
          'We will be performing system maintenance on Sunday, 2 AM - 4 AM. Services may be temporarily unavailable.',
      'date': '1 week ago',
      'icon': Icons.construction,
      'color': AppColors.warning,
      'isNew': false,
    },
    {
      'type': 'info',
      'title': 'New Verification Guidelines',
      'description':
          'Updated business verification process. Please ensure all documents are up to date for faster approval.',
      'date': '2 weeks ago',
      'icon': Icons.info,
      'color': const Color(0xFF3B82F6),
      'isNew': false,
    },
  ];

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
          'Announcements',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: _announcements.length,
        itemBuilder: (context, index) =>
            _buildAnnouncementCard(_announcements[index]),
      ),
    );
  }

  Widget _buildAnnouncementCard(Map<String, dynamic> announcement) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
        border: announcement['isNew']
            ? Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
                width: 2,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (announcement['isNew'])
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: AppColors.welcomeGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: const Text(
                'NEW',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: announcement['color'].withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    announcement['icon'],
                    color: announcement['color'],
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        announcement['title'],
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        announcement['description'],
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: AppColors.textTertiary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            announcement['date'],
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textTertiary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
