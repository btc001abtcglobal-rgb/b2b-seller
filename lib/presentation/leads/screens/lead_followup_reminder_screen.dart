import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen for managing lead follow-up reminders
class LeadFollowupReminderScreen extends StatefulWidget {
  const LeadFollowupReminderScreen({super.key});

  @override
  State<LeadFollowupReminderScreen> createState() =>
      _LeadFollowupReminderScreenState();
}

class _LeadFollowupReminderScreenState
    extends State<LeadFollowupReminderScreen> {
  final List<FollowupReminder> _upcomingReminders = [
    FollowupReminder(
      id: '1',
      buyerName: 'Vikram Industries',
      productName: 'Heavy Machinery',
      reminderTime: DateTime.now().add(const Duration(hours: 1)),
      action: 'Follow up on quotation',
      isOverdue: false,
    ),
    FollowupReminder(
      id: '2',
      buyerName: 'Tech Solutions',
      productName: 'Electronic Components',
      reminderTime: DateTime.now().add(const Duration(hours: 4)),
      action: 'Send product samples',
      isOverdue: false,
    ),
  ];

  final List<FollowupReminder> _overdueReminders = [
    FollowupReminder(
      id: '3',
      buyerName: 'Global Traders',
      productName: 'Industrial Tools',
      reminderTime: DateTime.now().subtract(const Duration(hours: 2)),
      action: 'Call for order confirmation',
      isOverdue: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
          'Follow-up Reminders',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, color: Colors.white),
            onPressed: _addNewReminder,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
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
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      '${_overdueReminders.length}',
                      'Overdue',
                      Icons.warning_amber_rounded,
                      AppColors.error,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      '${_upcomingReminders.length}',
                      'Upcoming',
                      Icons.schedule_rounded,
                      AppColors.success,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Overdue Reminders
                  if (_overdueReminders.isNotEmpty) ...[
                    Text(
                      'Overdue',
                      style: AppTextStyles.h3.copyWith(
                        fontWeight: FontWeight.w900,
                        color: AppColors.error,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._overdueReminders.map(
                      (reminder) => _buildReminderCard(reminder),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Upcoming Reminders
                  Text(
                    'Upcoming',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._upcomingReminders.map(
                    (reminder) => _buildReminderCard(reminder),
                  ),
                ],
              ),
            ),
          ],
        ),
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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTextStyles.h2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderCard(FollowupReminder reminder) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: reminder.isOverdue
            ? Border.all(color: AppColors.error, width: 2)
            : null,
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        children: [
          // Time Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (reminder.isOverdue ? AppColors.error : AppColors.primary)
                  .withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  color: reminder.isOverdue
                      ? AppColors.error
                      : AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  _formatReminderTime(
                    reminder.reminderTime,
                    reminder.isOverdue,
                  ),
                  style: AppTextStyles.bodySmall.copyWith(
                    color: reminder.isOverdue
                        ? AppColors.error
                        : AppColors.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (reminder.isOverdue) ...[
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'OVERDUE',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Reminder Details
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
                            reminder.buyerName,
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            reminder.productName,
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
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.task_alt_rounded,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          reminder.action,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _snoozeReminder(reminder),
                        icon: const Icon(Icons.snooze_rounded, size: 18),
                        label: const Text('Snooze'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          side: BorderSide(
                            color: AppColors.textTertiary.withValues(
                              alpha: 0.3,
                            ),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _completeReminder(reminder),
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: const Text('Complete'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.success,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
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

  String _formatReminderTime(DateTime time, bool isOverdue) {
    if (isOverdue) {
      final difference = DateTime.now().difference(time);
      if (difference.inHours < 1) {
        return '${difference.inMinutes}m overdue';
      } else if (difference.inDays < 1) {
        return '${difference.inHours}h overdue';
      } else {
        return '${difference.inDays}d overdue';
      }
    } else {
      final difference = time.difference(DateTime.now());
      if (difference.inHours < 1) {
        return 'In ${difference.inMinutes}m';
      } else if (difference.inDays < 1) {
        return 'In ${difference.inHours}h';
      } else {
        return 'In ${difference.inDays}d';
      }
    }
  }

  void _addNewReminder() {
    // Add new reminder logic
  }

  void _snoozeReminder(FollowupReminder reminder) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Snooze for',
              style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            _buildSnoozeOption('15 minutes'),
            _buildSnoozeOption('1 hour'),
            _buildSnoozeOption('4 hours'),
            _buildSnoozeOption('Tomorrow'),
          ],
        ),
      ),
    );
  }

  Widget _buildSnoozeOption(String duration) {
    return ListTile(
      title: Text(duration),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Snoozed for $duration')));
      },
    );
  }

  void _completeReminder(FollowupReminder reminder) {
    setState(() {
      _upcomingReminders.remove(reminder);
      _overdueReminders.remove(reminder);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reminder completed'),
        backgroundColor: AppColors.success,
      ),
    );
  }
}

// Models
class FollowupReminder {
  final String id;
  final String buyerName;
  final String productName;
  final DateTime reminderTime;
  final String action;
  final bool isOverdue;

  FollowupReminder({
    required this.id,
    required this.buyerName,
    required this.productName,
    required this.reminderTime,
    required this.action,
    required this.isOverdue,
  });
}
