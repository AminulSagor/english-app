import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';

/// "Are you sure you want to leave this room?" confirmation.
class LeaveRoomDialog extends StatelessWidget {
  const LeaveRoomDialog({required this.onLeave, required this.onCancel, super.key});

  final VoidCallback onLeave;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppPalette.background,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card.r)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg.w,
          AppSpacing.xl.h,
          AppSpacing.lg.w,
          AppSpacing.lg.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.r,
              height: 72.r,
              decoration: BoxDecoration(
                color: AppPalette.primaryLighter.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Container(
                width: 48.r,
                height: 48.r,
                decoration: const BoxDecoration(color: AppPalette.surface, shape: BoxShape.circle),
                child: Icon(Icons.logout, size: 22.r, color: AppPalette.primaryMid),
              ),
            ),
            SizedBox(height: AppSpacing.md.h),
            Text(
              'Are you sure you want to leave this room?',
              textAlign: TextAlign.center,
              style: AppTextStyles.headlineStrong.copyWith(fontSize: 22.sp),
            ),
            SizedBox(height: AppSpacing.sm.h),
            Text(
              "You'll lose your current spot in the active speaking queue and need to rejoin later.",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLargeRelaxed,
            ),
            SizedBox(height: AppSpacing.xl.h),
            CustomButton(label: 'Leave Room', size: CustomButtonSize.medium, onPressed: onLeave),
            SizedBox(height: AppSpacing.xs.h),
            CustomButton(
              label: 'Cancel',
              variant: CustomButtonVariant.text,
              size: CustomButtonSize.medium,
              onPressed: onCancel,
            ),
          ],
        ),
      ),
    );
  }
}
