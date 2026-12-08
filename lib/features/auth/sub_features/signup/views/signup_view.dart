import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/app_logo.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/auth/_widgets/auth_footer_link.dart';
import 'package:vanglish/features/auth/_widgets/contact_method_toggle.dart';
import 'package:vanglish/features/auth/_widgets/or_divider.dart';
import 'package:vanglish/features/auth/_widgets/social_auth_buttons.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/sub_features/signup/_widgets/signup_form.dart';
import 'package:vanglish/features/auth/sub_features/signup/controllers/signup_controller.dart';

/// Figma "Sign Up Screen - Email".
class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -90.h,
            right: -40.w,
            child: GlowBlob(size: 260, color: AppPalette.primaryMid.withValues(alpha: 0.1)),
          ),
          Positioned(
            bottom: -40.h,
            left: -40.w,
            child: GlowBlob(size: 280, color: AppPalette.secondary.withValues(alpha: 0.1)),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: AppSpacing.xs.w),
                  child: const AppBackButton(),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg.w,
                      AppSpacing.lg.h,
                      AppSpacing.lg.w,
                      AppSpacing.xxl.h,
                    ),
                    child: const _SignupContent(),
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

class _SignupContent extends GetView<SignupController> {
  const _SignupContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppLogo(size: 64),
        SizedBox(height: AppSpacing.lg.h),
        Text(
          'Join Banglish',
          style: AppTextStyles.displayLarge.copyWith(color: AppPalette.textPrimary),
        ),
        SizedBox(height: AppSpacing.xs.h),
        Text(
          'Create your account to start your learning journey with Banglish.',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textSecondary, height: 1.5),
        ),
        SizedBox(height: AppSpacing.xl.h),
        Obx(
          () => ContactMethodToggle(
            selected: controller.method.value,
            onChanged: controller.selectMethod,
            options: const [ContactMethod.phone, ContactMethod.email],
            padding: 6,
            tabVerticalPadding: 12,
          ),
        ),
        SizedBox(height: AppSpacing.lg.h),
        const SignupForm(),
        SizedBox(height: AppSpacing.xl.h),
        const OrDivider(text: 'Or, Sign Up with', textColor: AppPalette.textSecondary),
        SizedBox(height: AppSpacing.lg.h),
        Obx(
          () => SocialAuthButtons(
            filled: true,
            isLoading: controller.isSocialLoading.value,
            onSelected: controller.socialSignup,
          ),
        ),
        SizedBox(height: AppSpacing.xxl.h),
        AuthFooterLink(
          prompt: 'Already have an account?',
          action: 'Login',
          large: true,
          onTap: controller.goToLogin,
        ),
      ],
    );
  }
}
