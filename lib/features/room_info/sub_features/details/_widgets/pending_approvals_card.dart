import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Lilac card: "Pending Approvals — 12 members waiting to join" + Review.
class PendingApprovalsCard extends StatelessWidget {
  const PendingApprovalsCard({required this.count, required this.onReview, super.key});

  final int count;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.primaryLighter.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
        border: Border.all(color: AppPalette.primaryLight.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: AppPalette.primaryMid,
              borderRadius: BorderRadius.circular(AppRadius.sm.r),
            ),
            child: Icon(Icons.person_add_alt_1_outlined, size: 20.r, color: AppPalette.surface),
          ),
          SizedBox(width: AppSpacing.sm.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pending Approvals',
                  style: AppTextStyles.titleMedium.copyWith(color: AppPalette.primaryMid),
                ),
                Text('$count members waiting to join', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          Material(
            color: AppPalette.primaryMid,
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: InkWell(
              onTap: onReview,
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w, vertical: 10.h),
                child: Text(
                  'Review',
                  style: AppTextStyles.titleSmall.copyWith(color: AppPalette.surface),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
