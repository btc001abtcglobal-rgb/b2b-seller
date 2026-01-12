import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

enum BadgeStatus { verified, pending, rejected, active, inactive, underReview }

class StatusBadge extends StatelessWidget {
  final BadgeStatus status;
  final String? customLabel;
  final bool showIcon;

  const StatusBadge({
    super.key,
    required this.status,
    this.customLabel,
    this.showIcon = true,
  });

  Color get _backgroundColor {
    switch (status) {
      case BadgeStatus.verified:
      case BadgeStatus.active:
        return AppColors.success.withValues(alpha: 0.1);
      case BadgeStatus.pending:
      case BadgeStatus.underReview:
        return AppColors.warning.withValues(alpha: 0.1);
      case BadgeStatus.rejected:
      case BadgeStatus.inactive:
        return AppColors.error.withValues(alpha: 0.1);
    }
  }

  Color get _textColor {
    switch (status) {
      case BadgeStatus.verified:
      case BadgeStatus.active:
        return AppColors.success;
      case BadgeStatus.pending:
      case BadgeStatus.underReview:
        return AppColors.warning;
      case BadgeStatus.rejected:
      case BadgeStatus.inactive:
        return AppColors.error;
    }
  }

  IconData get _icon {
    switch (status) {
      case BadgeStatus.verified:
        return Icons.verified_rounded;
      case BadgeStatus.active:
        return Icons.check_circle_rounded;
      case BadgeStatus.pending:
        return Icons.schedule_rounded;
      case BadgeStatus.underReview:
        return Icons.hourglass_empty_rounded;
      case BadgeStatus.rejected:
        return Icons.cancel_rounded;
      case BadgeStatus.inactive:
        return Icons.block_rounded;
    }
  }

  String get _label {
    if (customLabel != null) return customLabel!;
    switch (status) {
      case BadgeStatus.verified:
        return 'Verified';
      case BadgeStatus.pending:
        return 'Pending';
      case BadgeStatus.rejected:
        return 'Rejected';
      case BadgeStatus.active:
        return 'Active';
      case BadgeStatus.inactive:
        return 'Inactive';
      case BadgeStatus.underReview:
        return 'Under Review';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Icon(_icon, size: 16, color: _textColor),
            const SizedBox(width: 4),
          ],
          Text(
            _label,
            style: AppTextStyles.bodySmall.copyWith(
              color: _textColor,
              fontWeight: FontWeight.w900,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
