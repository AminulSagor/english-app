import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/store/models/plan_model.dart';

/// One minutes pack; the popular plan is filled purple.
class PlanCard extends StatelessWidget {
  const PlanCard({required this.plan, required this.onChoose, super.key});

  final PlanModel plan;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final hot = plan.isPopular;
    final fg = hot ? AppPalette.onPrimary : AppPalette.textPrimary;
    final sub = hot ? AppPalette.primaryLighter : AppPalette.textSecondary;
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: hot ? null : AppPalette.surface,
        gradient: hot ? AppPalette.primaryDiagonalGradient : null,
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        border: hot ? null : Border.all(color: AppPalette.border),
        boxShadow: [
          BoxShadow(
            color: hot ? AppPalette.primaryShadow : AppPalette.cardShadow,
            offset: Offset(0, 12.h),
            blurRadius: 32.r,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(plan.name, style: AppTextStyles.titleLarge.copyWith(color: fg)),
              ),
              if (hot)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppPalette.surface.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    'MOST POPULAR',
                    style: AppTextStyles.caption.copyWith(color: AppPalette.onPrimary),
                  ),
                ),
            ],
          ),
          SizedBox(height: AppSpacing.xxs.h),
          Text(plan.tagline, style: AppTextStyles.bodyMedium.copyWith(color: sub)),
          SizedBox(height: AppSpacing.md.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(plan.priceLabel, style: AppTextStyles.displaySmall.copyWith(color: fg)),
              SizedBox(width: AppSpacing.xs.w),
              Text('/ ${plan.minutes} min', style: AppTextStyles.bodyLarge.copyWith(color: sub)),
            ],
          ),
          SizedBox(height: AppSpacing.md.h),
          for (final feature in plan.features)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xs.h),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18.r,
                    color: hot ? AppPalette.onPrimary : AppPalette.primaryMid,
                  ),
                  SizedBox(width: AppSpacing.xs.w),
                  Expanded(
                    child: Text(feature, style: AppTextStyles.bodyMedium.copyWith(color: fg)),
                  ),
                ],
              ),
            ),
          SizedBox(height: AppSpacing.sm.h),
          CustomButton(
            label: 'Choose ${plan.name}',
            size: CustomButtonSize.small,
            variant: hot ? CustomButtonVariant.secondary : CustomButtonVariant.primary,
            backgroundColor: hot ? AppPalette.surface : null,
            onPressed: onChoose,
          ),
        ],
      ),
    );
  }
}
