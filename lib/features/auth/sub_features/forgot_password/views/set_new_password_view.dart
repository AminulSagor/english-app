import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/auth/_widgets/icon_halo.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/controllers/set_new_password_controller.dart';

/// Figma "Set New Password" (step 3).
class SetNewPasswordView extends GetView<SetNewPasswordController> {
  const SetNewPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                  AppSpacing.lg.w,
                  AppSpacing.xl.h,
                  AppSpacing.lg.w,
                  AppSpacing.xxl.h,
                ),
                child: FormBuilder(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      const IconHalo(icon: AppIcons.key, iconWidth: 53, iconHeight: 56),
                      SizedBox(height: AppSpacing.xl.h),
                      Text(
                        'Set New Password',
                        style: AppTextStyles.displaySmall,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: AppSpacing.xs.h),
                      Text(
                        'Must be at least ${AppConstants.passwordMinLength} characters long',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textSecondary),
                      ),
                      SizedBox(height: AppSpacing.xl.h),
                      CustomTextField(
                        name: NewPasswordFields.password,
                        hint: 'Password',
                        isPassword: true,
                        prefixIcon: AppIcons.lock,
                        fillColor: AppPalette.surfaceDim,
                        textInputAction: TextInputAction.next,
                        validator: AppValidators.password(),
                      ),
                      SizedBox(height: AppSpacing.md.h),
                      CustomTextField(
                        name: NewPasswordFields.confirm,
                        hint: 'Confirm Password',
                        isPassword: true,
                        prefixIcon: AppIcons.lock,
                        fillColor: AppPalette.surfaceDim,
                        textInputAction: TextInputAction.done,
                        validator: AppValidators.matches(() => controller.enteredPassword),
                        onSubmitted: (_) => controller.submit(),
                      ),
                      SizedBox(height: 48.h),
                      Obx(
                        () => CustomButton(
                          label: 'Continue',
                          isLoading: controller.isSubmitting.value,
                          onPressed: controller.submit,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
