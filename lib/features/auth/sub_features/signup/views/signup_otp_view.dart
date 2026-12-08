import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/auth/_widgets/back_to_login_link.dart';
import 'package:vanglish/features/auth/_widgets/otp_code_input.dart';
import 'package:vanglish/features/auth/_widgets/resend_code_prompt.dart';
import 'package:vanglish/features/auth/controllers/otp_controller.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';

/// Figma "Signup - OTP".
class SignupOtpView extends GetView<OtpController> {
  const SignupOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final channel = controller.args.method == ContactMethod.email ? 'email' : 'phone';

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -60.h,
            right: -80.w,
            child: GlowBlob(
              size: 400,
              color: AppPalette.primaryMid.withValues(alpha: 0.08),
              blur: 60,
            ),
          ),
          Positioned(
            bottom: -40.h,
            left: -60.w,
            child: GlowBlob(size: 300, color: AppPalette.secondary.withValues(alpha: 0.06)),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.md.w,
                    AppSpacing.lg.h,
                    AppSpacing.lg.w,
                    0,
                  ),
                  child: Row(
                    children: [
                      const AppBackButton(color: AppPalette.accent),
                      Text(
                        'Verification',
                        style: AppTextStyles.titleButton.copyWith(color: AppPalette.accent),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg.w,
                      56.h,
                      AppSpacing.lg.w,
                      AppSpacing.xxl.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Verification Code Sent', style: AppTextStyles.heroLarge),
                        SizedBox(height: AppSpacing.md.h),
                        Text(
                          'We sent a code to your $channel. Check your messages to continue.',
                          style: AppTextStyles.bodyXLarge,
                        ),
                        SizedBox(height: 48.h),
                        OtpCodeInput(onChanged: controller.onCodeChanged),
                        SizedBox(height: 48.h),
                        Obx(
                          () => CustomButton(
                            label: 'Continue',
                            isLoading: controller.isSubmitting.value,
                            onPressed: controller.verify,
                          ),
                        ),
                        SizedBox(height: AppSpacing.lg.h),
                        const Center(child: ResendCodePrompt()),
                        SizedBox(height: 54.h),
                        const _SecureLayerCard(),
                        SizedBox(height: AppSpacing.xl.h),
                        Center(
                          child: BackToLoginLink(
                            icon: AppIcons.arrowLeftSmall,
                            onTap: controller.backToLogin,
                          ),
                        ),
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

class _SecureLayerCard extends StatelessWidget {
  const _SecureLayerCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 128.h,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        border: Border.all(color: AppPalette.surface.withValues(alpha: 0.2)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.alphaBlend(AppPalette.primaryMid.withValues(alpha: 0.05), AppPalette.glass),
            Color.alphaBlend(AppPalette.secondary.withValues(alpha: 0.1), AppPalette.glass),
          ],
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppSvgIcon(AppIcons.shield, width: 16, height: 20),
          SizedBox(width: AppSpacing.md.w),
          Text(
            'SECURE VERIFICATION LAYER',
            style: AppTextStyles.titleSmall.copyWith(
              color: AppPalette.primaryMid,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.35,
            ),
          ),
        ],
      ),
    );
  }
}
