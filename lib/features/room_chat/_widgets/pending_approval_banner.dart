import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Lilac banner telling the host how many people wait for approval.
class PendingApprovalBanner extends StatelessWidget {
  const PendingApprovalBanner({required this.count, required this.onReview, super.key});

  final int count;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final people = count == 1 ? '1 member is' : '$count members are';
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md.w,
        AppSpacing.sm.h,
        AppSpacing.sm.w,
        AppSpacing.sm.h,
      ),
      decoration: BoxDecoration(
        color: AppPalette.primaryLighter.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(AppRadius.card.r),
      ),
      child: Row(
        children: [
          Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              color: AppPalette.primaryLight.withValues(alpha: 0.35),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person_add_alt_1_outlined, size: 18.r, color: AppPalette.primaryMid),
          ),
          SizedBox(width: AppSpacing.sm.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pending Approval',
                  style: AppTextStyles.labelLarge.copyWith(color: AppPalette.primaryMid),
                ),
                Text(
                  '$people waiting for approval',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall.copyWith(color: AppPalette.tagTextMid),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.xs.w),
          Material(
            color: AppPalette.primaryMid,
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: InkWell(
              onTap: onReview,
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.md.w,
                  vertical: AppSpacing.xs.h,
                ),
                child: Text(
                  'REVIEW',
                  style: AppTextStyles.caption.copyWith(
                    color: AppPalette.surface,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
