import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../common/widgets/status_badge.dart';
import '../providers/verification_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class VerificationStatusScreen extends StatefulWidget {
  const VerificationStatusScreen({super.key});

  @override
  State<VerificationStatusScreen> createState() =>
      _VerificationStatusScreenState();
}

class _VerificationStatusScreenState extends State<VerificationStatusScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VerificationViewModel>().fetchStatus();
    });
  }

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
          'Verification Status',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Consumer<VerificationViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading && viewModel.status == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.error != null && viewModel.status == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${viewModel.error}'),
                  ElevatedButton(
                    onPressed: () => viewModel.fetchStatus(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final status = viewModel.status;
          if (status == null) {
            return const Center(child: Text('No verification data found'));
          }

          return RefreshIndicator(
            onRefresh: () => viewModel.fetchStatus(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatusCard(status.status),
                  const SizedBox(height: 24),
                  _buildTimeline(status.status),
                  const SizedBox(height: 24),
                  _buildDocumentChecklist(status.documents),
                  const SizedBox(height: 24),
                  _buildSupportCard(context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusCard(String status) {
    IconData icon;
    String title;
    String subtitle;

    switch (status.toLowerCase()) {
      case 'verified':
        icon = Icons.verified_rounded;
        title = 'Verified';
        subtitle = 'Your business is now verified';
        break;
      case 'rejected':
        icon = Icons.error_outline_rounded;
        title = 'Rejected';
        subtitle = 'Please check and re-upload documents';
        break;
      case 'under_review':
      case 'pending':
        icon = Icons.hourglass_empty_rounded;
        title = 'Under Review';
        subtitle = 'Your documents are being verified';
        break;
      default:
        icon = Icons.info_outline_rounded;
        title = 'Not Started';
        subtitle = 'Please upload documents to start verification';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.welcomeGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppColors.activeShadow,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 48, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: AppTextStyles.h1.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          if (status.toLowerCase() != 'verified') ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Estimated time: 2-3 business days',
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTimeline(String status) {
    final lowerStatus = status.toLowerCase();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Verification Timeline',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 20),
          _buildTimelineItem('Application Submitted', '', true, false),
          _buildTimelineItem(
            'Documents Under Review',
            lowerStatus == 'pending' || lowerStatus == 'under_review'
                ? 'In progress...'
                : '',
            lowerStatus != 'not_started',
            lowerStatus == 'pending' || lowerStatus == 'under_review',
          ),
          _buildTimelineItem(
            'Verification Complete',
            lowerStatus == 'verified' ? 'Completed' : 'Pending',
            lowerStatus == 'verified',
            false,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
    String title,
    String subtitle,
    bool isCompleted,
    bool isInProgress, {
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppColors.success
                    : isInProgress
                    ? AppColors.primary
                    : AppColors.textTertiary.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCompleted
                    ? Icons.check
                    : isInProgress
                    ? Icons.sync
                    : Icons.circle,
                color: isCompleted || isInProgress
                    ? Colors.white
                    : AppColors.textTertiary,
                size: 16,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted
                    ? AppColors.success.withValues(alpha: 0.3)
                    : AppColors.textTertiary.withValues(alpha: 0.2),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
                if (!isLast) const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentChecklist(List documents) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Document Status',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          if (documents.isEmpty)
            const Text('No documents uploaded yet.')
          else
            ...documents.map(
              (doc) =>
                  _buildDocumentItem(doc.type, _mapBadgeStatus(doc.status)),
            ),
        ],
      ),
    );
  }

  BadgeStatus _mapBadgeStatus(String status) {
    switch (status.toLowerCase()) {
      case 'verified':
        return BadgeStatus.verified;
      case 'rejected':
        return BadgeStatus.rejected;
      case 'under_review':
      case 'pending':
        return BadgeStatus.underReview;
      default:
        return BadgeStatus.pending;
    }
  }

  Widget _buildDocumentItem(String name, BadgeStatus status) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          StatusBadge(status: status),
        ],
      ),
    );
  }

  Widget _buildSupportCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          const Icon(Icons.support_agent, size: 40, color: AppColors.primary),
          const SizedBox(height: 12),
          Text(
            'Need Help?',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            'Contact our support team for any queries',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () async {
              final Uri emailLaunchUri = Uri(
                scheme: 'mailto',
                path: 'support@b2b.com',
                query: 'subject=Verification Support Request',
              );
              if (await canLaunchUrl(emailLaunchUri)) {
                await launchUrl(emailLaunchUri);
              } else {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not launch email app')),
                  );
                }
              }
            },
            icon: const Icon(Icons.chat, size: 20),
            label: const Text('Contact Support'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
