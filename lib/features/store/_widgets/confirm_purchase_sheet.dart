import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/store/models/plan_model.dart';

/// Order summary shown before paying.
class ConfirmPurchaseSheet extends StatelessWidget {
  const ConfirmPurchaseSheet({
    required this.plan,
    required this.onConfirm,
    required this.onCancel,
    super.key,
  });

  final PlanModel plan;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card.r)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg.w,
            AppSpacing.sm.h,
            AppSpacing.lg.w,
            AppSpacing.lg.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 48.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: AppPalette.indicatorInactive,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.lg.h),
              Text('Confirm Purchase', style: AppTextStyles.titleLarge),
              SizedBox(height: AppSpacing.xxs.h),
              Text(
                'Minutes are added to your account right after payment.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary),
              ),
              SizedBox(height: AppSpacing.md.h),
              Container(
                padding: EdgeInsets.all(AppSpacing.md.r),
                decoration: BoxDecoration(
                  color: AppPalette.navActiveBackground,
                  borderRadius: BorderRadius.circular(AppRadius.lg.r),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44.r,
                      height: 44.r,
                      decoration: const BoxDecoration(
                        gradient: AppPalette.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.timer_rounded, size: 22.r, color: AppPalette.onPrimary),
                    ),
                    SizedBox(width: AppSpacing.sm.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${plan.name} Plan', style: AppTextStyles.titleMedium),
                          Text(
                            '${plan.minutes} speaking minutes',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppPalette.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(plan.priceLabel, style: AppTextStyles.titleMedium),
                  ],
                ),
              ),
              SizedBox(height: AppSpacing.md.h),
              _Line(label: 'Subtotal', value: plan.priceLabel),
              const _Line(label: 'Tax', value: '৳0'),
              const Divider(color: AppPalette.divider),
              _Line(label: 'Total', value: '${plan.priceLabel} ${plan.currency}', strong: true),
              SizedBox(height: AppSpacing.lg.h),
              CustomButton(label: 'Pay ${plan.priceLabel}', onPressed: onConfirm),
              SizedBox(height: AppSpacing.xs.h),
              CustomButton(
                label: 'Cancel',
                variant: CustomButtonVariant.secondary,
                backgroundColor: AppPalette.navActiveBackground,
                onPressed: onCancel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value, this.strong = false});

  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final style = strong
        ? AppTextStyles.titleMedium
        : AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xxs.h),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}
