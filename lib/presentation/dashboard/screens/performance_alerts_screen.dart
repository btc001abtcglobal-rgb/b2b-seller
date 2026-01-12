import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen showing performance alerts and warnings
class PerformanceAlertsScreen extends StatefulWidget {
  const PerformanceAlertsScreen({super.key});

  @override
  State<PerformanceAlertsScreen> createState() =>
      _PerformanceAlertsScreenState();
}

class _PerformanceAlertsScreenState extends State<PerformanceAlertsScreen> {
  // Mock data
  final List<PerformanceAlert> _alerts = [
    PerformanceAlert(
      id: '1',
      type: AlertType.critical,
      title: 'Low Response Rate',
      description:
          'Your response rate has dropped to 65%. Maintain above 80% to avoid penalties.',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      actionRequired: true,
      icon: Icons.trending_down_rounded,
    ),
    PerformanceAlert(
      id: '2',
      type: AlertType.warning,
      title: 'Rating Below Average',
      description:
          'Your average rating (3.8) is below category average (4.2). Improve customer service.',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      actionRequired: true,
      icon: Icons.star_border_rounded,
    ),
    PerformanceAlert(
      id: '3',
      type: AlertType.info,
      title: 'Approaching Lead Limit',
      description:
          'You\'ve used 85% of your monthly lead quota. Consider upgrading your plan.',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      actionRequired: false,
      icon: Icons.info_outline_rounded,
    ),
    PerformanceAlert(
      id: '4',
      type: AlertType.warning,
      title: 'Incomplete Product Listings',
      description:
          '15 products missing images. Complete listings to improve visibility.',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      actionRequired: true,
      icon: Icons.inventory_2_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final criticalAlerts = _alerts
        .where((a) => a.type == AlertType.critical)
        .length;
    final warningAlerts = _alerts
        .where((a) => a.type == AlertType.warning)
        .length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.warning,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Performance Alerts',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {
              // Navigate to alert preferences
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header with Stats
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppColors.warning,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    '$criticalAlerts',
                    'Critical',
                    Icons.error_outline_rounded,
                    AppColors.error,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    '$warningAlerts',
                    'Warnings',
                    Icons.warning_amber_rounded,
                    AppColors.warning,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    '${_alerts.length - criticalAlerts - warningAlerts}',
                    'Info',
                    Icons.info_outline_rounded,
                    AppColors.primary,
                  ),
                ),
              ],
            ),
          ),

          // Alerts List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _alerts.length,
              itemBuilder: (context, index) {
                return _buildAlertCard(_alerts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.h3.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard(PerformanceAlert alert) {
    final alertColor = _getAlertColor(alert.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: alert.type == AlertType.critical
            ? Border.all(color: AppColors.error, width: 2)
            : null,
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        children: [
          // Alert Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: alertColor.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: alertColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(alert.icon, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alert.title,
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        _formatTimestamp(alert.timestamp),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: alertColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    alert.type.name.toUpperCase(),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Alert Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textPrimary,
                    height: 1.5,
                  ),
                ),
                if (alert.actionRequired) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            // Dismiss alert
                            setState(() {
                              _alerts.remove(alert);
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: AppColors.textTertiary.withValues(
                                alpha: 0.3,
                              ),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Dismiss',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // Take action
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: alertColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Take Action'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getAlertColor(AlertType type) {
    switch (type) {
      case AlertType.critical:
        return AppColors.error;
      case AlertType.warning:
        return AppColors.warning;
      case AlertType.info:
        return AppColors.primary;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}

// Models
enum AlertType { critical, warning, info }

class PerformanceAlert {
  final String id;
  final AlertType type;
  final String title;
  final String description;
  final DateTime timestamp;
  final bool actionRequired;
  final IconData icon;

  PerformanceAlert({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.actionRequired,
    required this.icon,
  });
}
