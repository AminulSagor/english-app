import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';

/// Figma "Profile Updated Popup".
class ProfileUpdatedDialog extends StatelessWidget {
  const ProfileUpdatedDialog({required this.onDismiss, super.key});

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppPalette.surface,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg.r)),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52.r,
              height: 52.r,
              decoration: const BoxDecoration(
                color: AppPalette.navActiveBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_circle_rounded, size: 28.r, color: AppPalette.primaryMid),
            ),
            SizedBox(height: AppSpacing.md.h),
            Text('Profile Updated Successfully', style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.xs.h),
            Text(
              'Your new profile photo, display name, and handle are now live.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
            ),
            SizedBox(height: AppSpacing.lg.h),
            CustomButton(label: 'Dismiss', size: CustomButtonSize.small, onPressed: onDismiss),
          ],
        ),
      ),
    );
  }
}
