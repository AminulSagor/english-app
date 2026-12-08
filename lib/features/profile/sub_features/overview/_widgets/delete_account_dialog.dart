import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';

/// Figma "Delete Account Confirmation".
class DeleteAccountDialog extends StatelessWidget {
  const DeleteAccountDialog({
    required this.isDeleting,
    required this.onDelete,
    required this.onCancel,
    super.key,
  });

  final bool isDeleting;
  final VoidCallback onDelete;
  final VoidCallback onCancel;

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
              decoration: BoxDecoration(
                color: AppPalette.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.delete_forever_rounded, size: 26.r, color: AppPalette.error),
            ),
            SizedBox(height: AppSpacing.md.h),
            Text('Delete Account', style: AppTextStyles.titleLarge),
            SizedBox(height: AppSpacing.xs.h),
            Text(
              'Are you sure you want to delete your account? '
              'This action is permanent and cannot be undone.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary),
            ),
            SizedBox(height: AppSpacing.lg.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Cancel',
                    size: CustomButtonSize.small,
                    variant: CustomButtonVariant.secondary,
                    backgroundColor: AppPalette.navActiveBackground,
                    onPressed: isDeleting ? null : onCancel,
                  ),
                ),
                SizedBox(width: AppSpacing.sm.w),
                Expanded(
                  child: CustomButton(
                    label: 'Delete',
                    size: CustomButtonSize.small,
                    variant: CustomButtonVariant.danger,
                    isLoading: isDeleting,
                    onPressed: onDelete,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
