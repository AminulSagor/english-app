import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/guest/controllers/guest_home_controller.dart';

/// "Join the Practice Community" modal shown when a guest taps Join Room.
class JoinPromptDialog extends GetView<GuestHomeController> {
  const JoinPromptDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppPalette.surface,
      insetPadding: EdgeInsets.all(AppSpacing.lg.r),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill.r)),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _PromptIcon(),
            SizedBox(height: AppSpacing.xl.h),
            Text(
              'Join the Practice\nCommunity',
              textAlign: TextAlign.center,
              style: AppTextStyles.headlineStrong.copyWith(height: 32 / 24),
            ),
            SizedBox(height: AppSpacing.sm.h),
            Text(
              'To join this live room and start practicing with others, please sign in or create an account.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLargeRelaxed,
            ),
            SizedBox(height: AppSpacing.xxl.h),
            CustomButton(
              label: 'Log In',
              size: CustomButtonSize.medium,
              onPressed: controller.goToLogin,
            ),
            SizedBox(height: AppSpacing.sm.h),
            CustomButton(
              label: 'Sign Up',
              variant: CustomButtonVariant.secondary,
              size: CustomButtonSize.medium,
              onPressed: controller.goToSignup,
            ),
            SizedBox(height: AppSpacing.sm.h),
            TextButton(
              onPressed: controller.closePrompt,
              child: Text(
                'Cancel',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppPalette.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromptIcon extends StatelessWidget {
  const _PromptIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 128.r,
      height: 128.r,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          GlowBlob(size: 128, color: AppPalette.primaryMid.withValues(alpha: 0.2), blur: 32),
          Container(
            width: 128.r,
            height: 128.r,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppPalette.primaryDiagonalGradient,
              boxShadow: [
                BoxShadow(
                  color: AppPalette.shadowSoft,
                  offset: Offset(0, 20),
                  blurRadius: 25,
                  spreadRadius: -5,
                ),
              ],
            ),
            child: const AppSvgIcon(AppIcons.voice, width: 44, height: 37.9),
          ),
          Positioned(
            top: -8.r,
            right: -8.r,
            child: Container(
              width: 40.r,
              height: 40.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppPalette.live,
                border: Border.all(color: AppPalette.surface, width: 4),
              ),
              child: const AppSvgIcon(AppIcons.heart, width: 16.7, height: 15.3),
            ),
          ),
        ],
      ),
    );
  }
}
