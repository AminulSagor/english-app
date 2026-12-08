import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Blocking dialog while a payment is in flight.
class ProcessingPaymentDialog extends StatelessWidget {
  const ProcessingPaymentDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: AppPalette.surface,
        insetPadding: EdgeInsets.symmetric(horizontal: 56.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg.r)),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 40.r,
                height: 40.r,
                child: const CircularProgressIndicator(
                  strokeWidth: 3,
                  color: AppPalette.primaryMid,
                ),
              ),
              SizedBox(height: AppSpacing.md.h),
              Text('Processing payment…', style: AppTextStyles.titleMedium),
              SizedBox(height: AppSpacing.xxs.h),
              Text(
                'Please don’t close the app.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
