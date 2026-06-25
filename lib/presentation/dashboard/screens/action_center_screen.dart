import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../leads/providers/lead_provider.dart';
import '../../products/providers/product_provider.dart';
import '../../verification/providers/verification_provider.dart';
import '../../business_profile/providers/business_provider.dart';
import '../../orders/providers/order_provider.dart';
import '../../chat/providers/chat_provider.dart';
import '../../rfq/providers/rfq_provider.dart';
import '../../analytics/providers/analytics_provider.dart';

/// Today's Action Center - Priority tasks and actions for the seller
class ActionCenterScreen extends StatefulWidget {
  const ActionCenterScreen({super.key});

  @override
  State<ActionCenterScreen> createState() => _ActionCenterScreenState();
}

class _ActionCenterScreenState extends State<ActionCenterScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LeadViewModel>().fetchLeads();
      context.read<ProductViewModel>().fetchProducts();
      context.read<VerificationViewModel>().fetchStatus();
      context.read<BusinessViewModel>().fetchProfile();
      context.read<OrderViewModel>().fetchOrders();
      context.read<ChatViewModel>().fetchInbox();
      context.read<RfqViewModel>().fetchRfqs();
      context.read<AnalyticsViewModel>().fetchDashboardSummary();
    });
  }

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
      body:
          Consumer6<
            LeadViewModel,
            ProductViewModel,
            VerificationViewModel,
            BusinessViewModel,
            OrderViewModel,
            ChatViewModel
          >(
            builder:
                (
                  context,
                  leadVm,
                  productVm,
                  verificationVm,
                  businessVm,
                  orderVm,
                  chatVm,
                  child,
                ) {
                  return Consumer<RfqViewModel>(
                    builder: (context, rfqVm, child) {
                      final analyticsVm = context.watch<AnalyticsViewModel>();
                      final actions = _generateActions(
                        leadVm,
                        productVm,
                        verificationVm,
                        businessVm,
                        orderVm,
                        chatVm,
                        rfqVm,
                        analyticsVm,
                      );
                      final completedCount = actions
                          .where((a) => a.isCompleted)
                          .length;
                      final totalCount = actions.length;

                      return Column(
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Progress',
                                          style: AppTextStyles.bodySmall
                                              .copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w900,
                                              ),
                                        ),
                                        Text(
                                          '$completedCount/$totalCount completed',
                                          style: AppTextStyles.bodySmall
                                              .copyWith(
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
                                        value: totalCount > 0
                                            ? completedCount / totalCount
                                            : 0,
                                        backgroundColor: Colors.white
                                            .withValues(alpha: 0.3),
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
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
                            child: actions.isEmpty
                                ? _buildEmptyState()
                                : ListView.builder(
                                    padding: const EdgeInsets.all(16),
                                    itemCount: actions.length,
                                    itemBuilder: (context, index) {
                                      return _buildActionCard(actions[index]);
                                    },
                                  ),
                          ),
                        ],
                      );
                    },
                  );
                },
          ),
    );
  }

  List<ActionItem> _generateActions(
    LeadViewModel leadVm,
    ProductViewModel productVm,
    VerificationViewModel verificationVm,
    BusinessViewModel businessVm,
    OrderViewModel orderVm,
    ChatViewModel chatVm,
    RfqViewModel rfqVm,
    AnalyticsViewModel analyticsVm,
  ) {
    final List<ActionItem> items = [];

    // 1. Leads Actions
    final highPriorityLeads = leadVm.leads
        .where((l) => l.priority == 'high')
        .length;
    if (highPriorityLeads > 0) {
      items.add(
        ActionItem(
          id: 'leads_high',
          title: 'Respond to $highPriorityLeads urgent leads',
          description: 'High priority buyers are waiting for your response',
          priority: Priority.urgent,
          type: ActionType.leads,
          dueTime: DateTime.now().add(const Duration(hours: 2)),
          isCompleted: false,
        ),
      );
    }

    // 2. Product Actions
    final productsNeedsWork = productVm.products
        .where((p) => p.price == 0)
        .length;
    if (productsNeedsWork > 0) {
      items.add(
        ActionItem(
          id: 'products_price',
          title: 'Update prices for $productsNeedsWork products',
          description: 'Products with ₹0 price receive 80% fewer leads',
          priority: Priority.high,
          type: ActionType.products,
          dueTime: DateTime.now().add(const Duration(hours: 4)),
          isCompleted: false,
        ),
      );
    }

    // 3. Verification Actions
    final vStatus = verificationVm.status?.status.toLowerCase();
    if (vStatus == 'not_started' || vStatus == 'rejected') {
      items.add(
        ActionItem(
          id: 'verification',
          title: vStatus == 'rejected'
              ? 'Fix Verification Issues'
              : 'Complete Profile Verification',
          description: vStatus == 'rejected'
              ? 'Documents were rejected. Click to see details.'
              : 'Get verified badge to build buyer trust',
          priority: Priority.urgent,
          type: ActionType.profile,
          dueTime: DateTime.now().add(const Duration(days: 1)),
          isCompleted: false,
        ),
      );
    }

    // 4. Drafts
    final drafts = productVm.products.where((p) => p.status == 'draft').length;
    if (drafts > 0) {
      items.add(
        ActionItem(
          id: 'drafts',
          title: 'Publish $drafts draft products',
          description: 'Complete your listings to start receiving enquiries',
          priority: Priority.medium,
          type: ActionType.products,
          dueTime: DateTime.now().add(const Duration(hours: 8)),
          isCompleted: false,
        ),
      );
    }

    // 5. Profile Completion
    final profileCompletion =
        businessVm.business?.profileCompletionPercentage ?? 0;
    if (profileCompletion < 100) {
      items.add(
        ActionItem(
          id: 'profile_completion',
          title: 'Complete your Business Profile',
          description:
              'Your profile is only $profileCompletion% complete. Finished profiles get 2x more trust.',
          priority: profileCompletion < 50 ? Priority.high : Priority.medium,
          type: ActionType.profile,
          dueTime: DateTime.now().add(const Duration(days: 2)),
          isCompleted: false,
        ),
      );
    }

    // 6. Unread Messages
    final unreadMessages = chatVm.inbox.fold(
      0,
      (sum, conv) => sum + conv.unreadCount,
    );
    if (unreadMessages > 0) {
      items.add(
        ActionItem(
          id: 'unread_messages',
          title: 'Reply to $unreadMessages unread messages',
          description: 'Buyers expect a response within 2 hours',
          priority: Priority.high,
          type: ActionType.chat,
          dueTime: DateTime.now().add(const Duration(hours: 1)),
          isCompleted: false,
        ),
      );
    }

    // 7. Open RFQs
    final openRfqs = rfqVm.rfqs.where((r) => r.status == 'open').length;
    if (openRfqs > 0) {
      items.add(
        ActionItem(
          id: 'open_rfqs',
          title: 'Submit quotes for $openRfqs open RFQs',
          description: 'New quoting opportunities in your categories',
          priority: Priority.medium,
          type: ActionType.rfq,
          dueTime: DateTime.now().add(const Duration(hours: 12)),
          isCompleted: false,
        ),
      );
    }

    // 8. Pending Orders
    final pendingOrders = orderVm.orders.where((o) => o.isPending).length;
    if (pendingOrders > 0) {
      items.add(
        ActionItem(
          id: 'pending_orders',
          title: 'Process $pendingOrders pending orders',
          description: 'Confirm these orders to start fulfillment',
          priority: Priority.urgent,
          type: ActionType.orders,
          dueTime: DateTime.now().add(const Duration(hours: 6)),
          isCompleted: false,
        ),
      );
    }

    // 9. Trust Score
    final trustScore = analyticsVm.summary?.trustScore ?? 0.0;
    if (trustScore > 0 && trustScore < 4.0) {
      items.add(
        ActionItem(
          id: 'low_trust_score',
          title: 'Improve your Trust Score',
          description:
              'Your score is $trustScore/5.0. Buyers prefer 4.0+ rated sellers.',
          priority: Priority.high,
          type: ActionType.profile,
          dueTime: DateTime.now().add(const Duration(days: 3)),
          isCompleted: false,
        ),
      );
    }

    return items;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt_rounded,
            size: 80,
            color: AppColors.success.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 16),
          Text(
            'All Caught Up!',
            style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            'No urgent actions at the moment.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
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
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        action.description,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.textTertiary,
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
      case ActionType.rfq:
        return Icons.request_quote_outlined;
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
      case ActionType.rfq:
        return AppColors.primary;
    }
  }

  void _handleActionTap(ActionItem action) {
    switch (action.type) {
      case ActionType.leads:
        Navigator.pop(context); // Go back to home
        // In home, we would ideally switch to leads tab
        break;
      case ActionType.products:
        if (action.id == 'products_price') {
          Navigator.pushNamed(context, RouteNames.stockManagement);
        } else {
          Navigator.pushNamed(context, RouteNames.productList);
        }
        break;
      case ActionType.profile:
        if (action.id == 'profile_completion' ||
            action.id == 'low_trust_score') {
          Navigator.pushNamed(context, RouteNames.editProfile);
        } else {
          Navigator.pushNamed(context, RouteNames.verificationStatus);
        }
        break;
      case ActionType.chat:
        Navigator.pushNamed(context, RouteNames.chatInbox);
        break;
      case ActionType.orders:
        Navigator.pushNamed(context, RouteNames.orderList);
        break;
      case ActionType.rfq:
        Navigator.pushNamed(context, RouteNames.rfqList);
        break;
      default:
        break;
    }
  }
}

// Models
enum Priority { urgent, high, medium, low }

enum ActionType { leads, products, profile, chat, orders, rfq }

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
