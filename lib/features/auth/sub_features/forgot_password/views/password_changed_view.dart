import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/controllers/forgot_password_controller.dart';

/// Figma "Password Change Confirmation" (step 4).
class PasswordChangedView extends GetView<ForgotPasswordController> {
  const PasswordChangedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.lg.r),
            child: Container(
              padding: EdgeInsets.all(AppSpacing.xl.r),
              decoration: BoxDecoration(
                color: AppPalette.surface,
                borderRadius: BorderRadius.circular(AppRadius.card.r),
                boxShadow: const [
                  BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 24), blurRadius: 40),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppSvgIcon(AppIcons.partyPopper, width: 192, height: 192),
                  SizedBox(height: AppSpacing.xl.h),
                  Text(
                    'Password\nChanged!',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headlineLarge.copyWith(height: 36 / 30),
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  Text(
                    'Your password has been successfully updated. '
                    'You can now log in with your new credentials.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyLargeRelaxed,
                  ),
                  SizedBox(height: AppSpacing.xxl.h),
                  CustomButton(
                    label: 'Back to Login',
                    size: CustomButtonSize.medium,
                    onPressed: controller.backToLogin,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
