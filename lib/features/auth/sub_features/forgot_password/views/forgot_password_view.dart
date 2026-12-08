import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/auth/_widgets/back_to_login_link.dart';
import 'package:vanglish/features/auth/_widgets/contact_method_toggle.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/_widgets/sparkle_badge.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/controllers/forgot_password_controller.dart';

/// Figma "Reset password" (step 1).
class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            bottom: -96.h,
            right: -96.w,
            child: GlowBlob(size: 384, color: AppPalette.glow),
          ),
          Positioned(
            bottom: -96.h,
            left: -98.w,
            child: GlowBlob(size: 384, color: AppPalette.primaryLighter.withValues(alpha: 0.2)),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(AppSpacing.xs.w, AppSpacing.xs.h, 0, 0),
                  child: const AppBackButton(color: AppPalette.accent),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg.w,
                      AppSpacing.xl.h,
                      AppSpacing.lg.w,
                      AppSpacing.xxl.h,
                    ),
                    child: Column(
                      children: [
                        const SparkleBadge(),
                        SizedBox(height: AppSpacing.lg.h),
                        Text(
                          'Forgot Password?',
                          style: AppTextStyles.hero,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: AppSpacing.sm.h),
                        Text(
                          'No worries! Enter your details\nbelow to recover your access.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyLargeRelaxed,
                        ),
                        SizedBox(height: AppSpacing.xl.h),
                        Obx(
                          () => ContactMethodToggle(
                            selected: controller.method.value,
                            onChanged: controller.selectMethod,
                            padding: 6,
                            tabVerticalPadding: 12,
                          ),
                        ),
                        SizedBox(height: AppSpacing.xl.h),
                        const _ForgotForm(),
                        SizedBox(height: 56.h),
                        BackToLoginLink(
                          icon: AppIcons.login,
                          iconWidth: 13.5,
                          iconHeight: 13.5,
                          color: AppPalette.primaryMid,
                          onTap: controller.backToLogin,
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

class _ForgotForm extends GetView<ForgotPasswordController> {
  const _ForgotForm();

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: controller.formKey,
      child: Column(
        children: [
          Obx(
            () => controller.method.value == ContactMethod.email
                ? CustomTextField(
                    key: const ValueKey(ForgotPasswordFields.email),
                    name: ForgotPasswordFields.email,
                    label: 'Email Address',
                    labelPosition: FieldLabelPosition.above,
                    hint: 'example@studio.com',
                    prefixIcon: AppIcons.mail,
                    fillColor: AppPalette.surfaceDim,
                    tall: true,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    validator: AppValidators.email(),
                    onSubmitted: (_) => controller.sendCode(),
                  )
                : CustomTextField(
                    key: const ValueKey(ForgotPasswordFields.phone),
                    name: ForgotPasswordFields.phone,
                    label: 'Phone Number',
                    labelPosition: FieldLabelPosition.above,
                    hint: '+880 1XXX XXXXXX',
                    fillColor: AppPalette.surfaceDim,
                    tall: true,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    validator: AppValidators.phone(),
                    onSubmitted: (_) => controller.sendCode(),
                  ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          Obx(
            () => CustomButton(
              label: 'Continue',
              isLoading: controller.isSubmitting.value,
              onPressed: controller.sendCode,
              trailing: const AppSvgIcon(AppIcons.chevronRight, width: 7.4, height: 12),
            ),
          ),
        ],
      ),
    );
  }
}
