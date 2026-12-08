import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/auth/_widgets/back_to_login_link.dart';
import 'package:vanglish/features/auth/_widgets/icon_halo.dart';
import 'package:vanglish/features/auth/_widgets/otp_code_input.dart';
import 'package:vanglish/features/auth/_widgets/resend_code_prompt.dart';
import 'package:vanglish/features/auth/controllers/otp_controller.dart';

/// Figma "Receive OTP for Forgot pass" (step 2).
class ForgotPasswordOtpView extends GetView<OtpController> {
  const ForgotPasswordOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 170.h,
            right: -80.w,
            child: GlowBlob(
              size: 320,
              color: AppPalette.primaryMid.withValues(alpha: 0.1),
              blur: 40,
            ),
          ),
          Positioned(
            bottom: 160.h,
            left: -80.w,
            child: GlowBlob(
              size: 256,
              color: AppPalette.secondary.withValues(alpha: 0.1),
              blur: 30,
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(AppSpacing.md.w, AppSpacing.md.h, 0, 0),
                  child: const AppBackButton(color: AppPalette.accent),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.xl.w,
                      AppSpacing.md.h,
                      AppSpacing.xl.w,
                      AppSpacing.xxl.h,
                    ),
                    child: Column(
                      children: [
                        const _OtpCard(),
                        SizedBox(height: 48.h),
                        const _SecureRecoveryNote(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OtpCard extends GetView<OtpController> {
  const _OtpCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 26.h, 20.w, 21.h),
      decoration: BoxDecoration(
        color: AppPalette.glass,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
        border: Border.all(color: AppPalette.surface.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: AppPalette.primaryMid.withValues(alpha: 0.12),
            offset: const Offset(0, 32),
            blurRadius: 64,
            spreadRadius: -16,
          ),
        ],
      ),
      child: Column(
        children: [
          const IconHalo(icon: AppIcons.mailBadge, iconWidth: 40, iconHeight: 36),
          SizedBox(height: AppSpacing.lg.h),
          Text(
            'Verification Code Sent',
            style: AppTextStyles.headlineStrong,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.sm.h),
          Text(
            "We've sent a ${AppConstants.otpLength}-digit code to your registered device. "
            'Please enter it below to continue.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLargeRelaxed,
          ),
          SizedBox(height: 18.h),
          OtpCodeInput(
            onChanged: controller.onCodeChanged,
            boxColor: AppPalette.surfaceDim.withValues(alpha: 0.5),
            radius: AppRadius.pill,
            placeholder: '•',
            placeholderColor: AppPalette.textMuted,
            spaceEvenly: false,
          ),
          SizedBox(height: 18.h),
          Obx(
            () => CustomButton(
              label: 'Continue',
              isLoading: controller.isSubmitting.value,
              onPressed: controller.verify,
            ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          const ResendCodePrompt(stacked: true, large: false),
          SizedBox(height: AppSpacing.md.h),
          BackToLoginLink(
            icon: AppIcons.arrowLeftSmall,
            iconWidth: 12,
            iconHeight: 8,
            color: AppPalette.secondary,
            onTap: controller.backToLogin,
          ),
        ],
      ),
    );
  }
}

class _SecureRecoveryNote extends StatelessWidget {
  const _SecureRecoveryNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(25.r),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        border: Border.all(color: AppPalette.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppSvgIcon(AppIcons.shieldLock, width: 16, height: 20),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SECURE RECOVERY',
                  style: AppTextStyles.labelCaps.copyWith(letterSpacing: 0.6),
                ),
                SizedBox(height: 3.h),
                Text(
                  'Verification ensures your account stays protected during the recovery process.',
                  style: AppTextStyles.bodyMedium.copyWith(height: 19.25 / 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
