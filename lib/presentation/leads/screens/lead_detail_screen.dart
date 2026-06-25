import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

import '../../../domain/entities/lead/lead.dart';

import 'package:provider/provider.dart';
import '../providers/lead_provider.dart';

class LeadDetailScreen extends StatefulWidget {
  final Lead lead;

  const LeadDetailScreen({super.key, required this.lead});

  @override
  State<LeadDetailScreen> createState() => _LeadDetailScreenState();
}

class _LeadDetailScreenState extends State<LeadDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LeadViewModel>().fetchLeadById(widget.lead.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LeadViewModel>(
      builder: (context, leadVm, child) {
        // Use the fetched full lead details if available and ID matches, otherwise use the passed lead object (from list)
        // Ideally, the list object is a placeholder until full details load.
        final lead =
            (leadVm.currentLead != null &&
                leadVm.currentLead!.id == widget.lead.id)
            ? leadVm.currentLead!
            : widget.lead;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.textPrimary,
                size: 20,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'Enquiry Details',
              style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
            ),
            centerTitle: true,
          ),
          body: leadVm.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBuyerHeader(context, lead),
                      const SizedBox(height: 32),
                      _buildRequirementSummary(lead),
                      const SizedBox(height: 32),
                      _buildSectionTitle('Full Requirement'),
                      const SizedBox(height: 12),
                      _buildRequirementBox(lead),
                      const SizedBox(height: 32),
                      _buildSectionTitle('Lead Status Timeline'),
                      const SizedBox(height: 16),
                      _buildTimeline(lead),
                    ],
                  ),
                ),
          bottomNavigationBar: _buildActionCenter(context),
        );
      },
    );
  }

  Widget _buildBuyerHeader(BuildContext context, Lead lead) {
    return Row(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.iconBgLeads,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              lead.buyerName.isNotEmpty ? lead.buyerName[0] : '?',
              style: AppTextStyles.h1.copyWith(
                color: AppColors.iconLeads,
                fontSize: 24,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                lead.buyerName,
                style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.textTertiary,
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    lead.buyerCompany ?? 'Unknown Company',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () =>
              Navigator.pushNamed(context, RouteNames.buyerRequirement),
          icon: const Icon(
            Icons.info_outline_rounded,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildRequirementSummary(Lead lead) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStat(
            'Quantity',
            lead.requirements?['quantity']?.toString() ??
                lead.requirements?['qty']?.toString() ??
                'N/A',
          ),
          _buildStat(
            'Target Price',
            lead.requirements?['target_price']?.toString() ??
                lead.requirements?['budget']?.toString() ??
                'N/A',
          ),
          _buildStat('Urgency', lead.priority ?? 'Normal'),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textTertiary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.h3.copyWith(
        fontWeight: FontWeight.w900,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildRequirementBox(Lead lead) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Product: ${lead.requirements?['product_category'] ?? lead.requirement}',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            lead.requirements?['additional_notes'] ??
                lead.requirements?['message'] ??
                'No additional details provided.',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
              height: 1.6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(Lead lead) {
    return Column(
      children: [
        _buildTimelineItem(
          'Requirement Posted',
          lead.createdAt != null
              ? '${lead.createdAt!.hour}:${lead.createdAt!.minute.toString().padLeft(2, '0')}'
              : 'Recently',
          true,
        ),
        // Placeholder timeline items. Real implementation would fetch history.
        _buildTimelineItem('Current Status', lead.status ?? 'New', true),
      ],
    );
  }

  Widget _buildTimelineItem(String title, String sub, bool isDone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: isDone ? AppColors.success : const Color(0xFFE2E8F0),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.w900,
                    color: isDone
                        ? AppColors.textPrimary
                        : AppColors.textTertiary,
                  ),
                ),
                Text(
                  sub,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCenter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildCircularAction(
            Icons.phone_rounded,
            const Color(0xFFF0FDF4),
            AppColors.success,
            () => Navigator.pushNamed(context, RouteNames.callBuyer),
          ),
          const SizedBox(width: 16),
          _buildCircularAction(
            Icons.chat_bubble_rounded,
            const Color(0xFFF0F9FF),
            AppColors.primary,
            () => Navigator.pushNamed(context, RouteNames.enquiryChatThread),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteNames.enquiryChatThread),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 4,
              ),
              child: const Text(
                'Send Proposal',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularAction(
    IconData icon,
    Color bg,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(child: Icon(icon, color: color, size: 24)),
      ),
    );
  }
}
