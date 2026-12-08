import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';

/// "LIMITED OFFER / Upgrade Plan" card for free users.
class UpgradeOfferCard extends StatelessWidget {
  const UpgradeOfferCard({required this.onUpgrade, super.key});

  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: AppPalette.navActiveBackground,
                  borderRadius: BorderRadius.circular(AppRadius.sm.r),
                ),
                child: Icon(
                  Icons.workspace_premium_rounded,
                  size: 20.r,
                  color: AppPalette.primaryMid,
                ),
              ),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LIMITED OFFER',
                      style: AppTextStyles.caption.copyWith(color: AppPalette.primaryMid),
                    ),
                    Text('Upgrade Plan', style: AppTextStyles.titleSmall),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: AppPalette.navActiveBackground,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  '50% OFF',
                  style: AppTextStyles.caption.copyWith(color: AppPalette.primaryMid),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm.h),
          CustomButton(label: 'Upgrade Plan', size: CustomButtonSize.small, onPressed: onUpgrade),
        ],
      ),
    );
  }
}
