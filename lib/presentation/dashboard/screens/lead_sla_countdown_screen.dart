import 'package:flutter/material.dart';
import 'dart:async';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen showing active leads with SLA countdown timers
class LeadSLACountdownScreen extends StatefulWidget {
  const LeadSLACountdownScreen({super.key});

  @override
  State<LeadSLACountdownScreen> createState() => _LeadSLACountdownScreenState();
}

class _LeadSLACountdownScreenState extends State<LeadSLACountdownScreen> {
  Timer? _timer;

  // Mock data
  final List<LeadWithSLA> _leads = [
    LeadWithSLA(
      id: '1',
      buyerName: 'Vikram Industries',
      productName: 'Heavy Machinery',
      slaDeadline: DateTime.now().add(const Duration(minutes: 45)),
      leadValue: '₹5,00,000',
      urgencyLevel: UrgencyLevel.critical,
    ),
    LeadWithSLA(
      id: '2',
      buyerName: 'Tech Solutions Pvt Ltd',
      productName: 'Electronic Components',
      slaDeadline: DateTime.now().add(const Duration(hours: 2)),
      leadValue: '₹2,50,000',
      urgencyLevel: UrgencyLevel.high,
    ),
    LeadWithSLA(
      id: '3',
      buyerName: 'Global Traders',
      productName: 'Industrial Tools',
      slaDeadline: DateTime.now().add(const Duration(hours: 5)),
      leadValue: '₹1,80,000',
      urgencyLevel: UrgencyLevel.medium,
    ),
    LeadWithSLA(
      id: '4',
      buyerName: 'Metro Construction',
      productName: 'Building Materials',
      slaDeadline: DateTime.now().add(const Duration(hours: 12)),
      leadValue: '₹3,20,000',
      urgencyLevel: UrgencyLevel.low,
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Update countdown every second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Sort by urgency
    _leads.sort((a, b) => a.slaDeadline.compareTo(b.slaDeadline));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Lead SLA Countdown',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {
              // Navigate to SLA settings
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Active Leads',
                  style: AppTextStyles.h3.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Respond quickly to maintain your SLA performance',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),

          // Leads List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _leads.length,
              itemBuilder: (context, index) {
                return _buildLeadCard(_leads[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeadCard(LeadWithSLA lead) {
    final timeRemaining = lead.slaDeadline.difference(DateTime.now());
    final urgencyColor = _getUrgencyColor(lead.urgencyLevel);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: lead.urgencyLevel == UrgencyLevel.critical
            ? Border.all(color: AppColors.error, width: 2)
            : null,
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        children: [
          // Countdown Timer Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: urgencyColor.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.timer_outlined, color: urgencyColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Time Remaining',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: urgencyColor,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                Text(
                  _formatTimeRemaining(timeRemaining),
                  style: AppTextStyles.h3.copyWith(
                    color: urgencyColor,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),

          // Lead Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.iconBgLeads,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.business_rounded,
                        color: AppColors.iconLeads,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lead.buyerName,
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            lead.productName,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lead Value',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          lead.leadValue,
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: FontWeight.w900,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Quick response action
                      },
                      icon: const Icon(Icons.reply_rounded, size: 18),
                      label: const Text('Respond'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: urgencyColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getUrgencyColor(UrgencyLevel level) {
    switch (level) {
      case UrgencyLevel.critical:
        return AppColors.error;
      case UrgencyLevel.high:
        return AppColors.warning;
      case UrgencyLevel.medium:
        return AppColors.primary;
      case UrgencyLevel.low:
        return AppColors.success;
    }
  }

  String _formatTimeRemaining(Duration duration) {
    if (duration.isNegative) {
      return 'EXPIRED';
    }

    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }
}

// Models
enum UrgencyLevel { critical, high, medium, low }

class LeadWithSLA {
  final String id;
  final String buyerName;
  final String productName;
  final DateTime slaDeadline;
  final String leadValue;
  final UrgencyLevel urgencyLevel;

  LeadWithSLA({
    required this.id,
    required this.buyerName,
    required this.productName,
    required this.slaDeadline,
    required this.leadValue,
    required this.urgencyLevel,
  });
}
