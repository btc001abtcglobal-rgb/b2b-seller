import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Today's Action Center - Priority tasks and actions for the seller
class ActionCenterScreen extends StatefulWidget {
  const ActionCenterScreen({super.key});

  @override
  State<ActionCenterScreen> createState() => _ActionCenterScreenState();
}

class _ActionCenterScreenState extends State<ActionCenterScreen> {
  // Mock data
  final List<ActionItem> _actions = [
    ActionItem(
      id: '1',
      title: 'Respond to 3 urgent leads',
      description: 'SLA expires in 2 hours',
      priority: Priority.urgent,
      type: ActionType.leads,
      dueTime: DateTime.now().add(const Duration(hours: 2)),
      isCompleted: false,
    ),
    ActionItem(
      id: '2',
      title: 'Update product prices',
      description: '12 products need price updates',
      priority: Priority.high,
      type: ActionType.products,
      dueTime: DateTime.now().add(const Duration(hours: 6)),
      isCompleted: false,
    ),
    ActionItem(
      id: '3',
      title: 'Complete profile verification',
      description: 'Add GST certificate',
      priority: Priority.medium,
      type: ActionType.profile,
      dueTime: DateTime.now().add(const Duration(days: 1)),
      isCompleted: false,
    ),
    ActionItem(
      id: '4',
      title: 'Respond to buyer messages',
      description: '5 unread messages',
      priority: Priority.high,
      type: ActionType.chat,
      dueTime: DateTime.now().add(const Duration(hours: 4)),
      isCompleted: false,
    ),
  ];

  int get _completedCount => _actions.where((a) => a.isCompleted).length;
  int get _totalCount => _actions.length;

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
          'Action Center',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: Column(
        children: [
          // Header with Progress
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
                  'Today\'s Priority Tasks',
                  style: AppTextStyles.h3.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Complete these actions to improve your seller performance',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 16),

                // Progress Bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Progress',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          '$_completedCount/$_totalCount completed',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _totalCount > 0
                            ? _completedCount / _totalCount
                            : 0,
                        backgroundColor: Colors.white.withValues(alpha: 0.3),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Actions List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _actions.length,
              itemBuilder: (context, index) {
                return _buildActionCard(_actions[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(ActionItem action) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: action.priority == Priority.urgent
            ? Border.all(color: AppColors.error, width: 2)
            : null,
        boxShadow: AppColors.softShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _handleActionTap(action),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Checkbox
                GestureDetector(
                  onTap: () {
                    setState(() {
                      action.isCompleted = !action.isCompleted;
                    });
                  },
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: action.isCompleted
                          ? AppColors.success
                          : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: action.isCompleted
                            ? AppColors.success
                            : const Color(0xFFE2E8F0),
                        width: 2,
                      ),
                    ),
                    child: action.isCompleted
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 16,
                          )
                        : null,
                  ),
                ),
                const SizedBox(width: 12),

                // Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _getActionColor(action.type).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getActionIcon(action.type),
                    color: _getActionColor(action.type),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        action.title,
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w900,
                          decoration: action.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        action.description,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 14,
                            color: _getPriorityColor(action.priority),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatDueTime(action.dueTime),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: _getPriorityColor(action.priority),
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Priority Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getPriorityColor(
                      action.priority,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    action.priority.name.toUpperCase(),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: _getPriorityColor(action.priority),
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getActionIcon(ActionType type) {
    switch (type) {
      case ActionType.leads:
        return Icons.people_outline_rounded;
      case ActionType.products:
        return Icons.inventory_2_outlined;
      case ActionType.profile:
        return Icons.person_outline_rounded;
      case ActionType.chat:
        return Icons.chat_bubble_outline_rounded;
      case ActionType.orders:
        return Icons.shopping_bag_outlined;
    }
  }

  Color _getActionColor(ActionType type) {
    switch (type) {
      case ActionType.leads:
        return AppColors.iconLeads;
      case ActionType.products:
        return AppColors.iconOrders;
      case ActionType.profile:
        return AppColors.iconSales;
      case ActionType.chat:
        return AppColors.iconViews;
      case ActionType.orders:
        return AppColors.iconOrders;
    }
  }

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.urgent:
        return AppColors.error;
      case Priority.high:
        return AppColors.warning;
      case Priority.medium:
        return AppColors.primary;
      case Priority.low:
        return AppColors.textTertiary;
    }
  }

  String _formatDueTime(DateTime dueTime) {
    final now = DateTime.now();
    final difference = dueTime.difference(now);

    if (difference.isNegative) {
      return 'Overdue';
    } else if (difference.inHours < 1) {
      return 'Due in ${difference.inMinutes}m';
    } else if (difference.inDays < 1) {
      return 'Due in ${difference.inHours}h';
    } else {
      return 'Due in ${difference.inDays}d';
    }
  }

  void _handleActionTap(ActionItem action) {
    // Navigate to relevant screen based on action type
    switch (action.type) {
      case ActionType.leads:
        // Navigator.pushNamed(context, RouteNames.leads);
        break;
      case ActionType.products:
        // Navigator.pushNamed(context, RouteNames.products);
        break;
      case ActionType.profile:
        // Navigator.pushNamed(context, RouteNames.profile);
        break;
      case ActionType.chat:
        // Navigator.pushNamed(context, RouteNames.chat);
        break;
      case ActionType.orders:
        // Navigator.pushNamed(context, RouteNames.orders);
        break;
    }
  }
}

// Models
enum Priority { urgent, high, medium, low }

enum ActionType { leads, products, profile, chat, orders }

class ActionItem {
  final String id;
  final String title;
  final String description;
  final Priority priority;
  final ActionType type;
  final DateTime dueTime;
  bool isCompleted;

  ActionItem({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.type,
    required this.dueTime,
    required this.isCompleted,
  });
}
