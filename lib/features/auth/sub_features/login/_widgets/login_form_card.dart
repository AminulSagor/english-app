import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/auth/_widgets/contact_method_toggle.dart';
import 'package:vanglish/features/auth/_widgets/or_divider.dart';
import 'package:vanglish/features/auth/_widgets/social_auth_buttons.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/sub_features/login/controllers/login_controller.dart';

/// White card holding the login form.
class LoginFormCard extends GetView<LoginController> {
  const LoginFormCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(33.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        border: Border.all(color: AppPalette.cardBorder),
        boxShadow: const [
          BoxShadow(color: AppPalette.shadow, offset: Offset(0, 8), blurRadius: 20),
        ],
      ),
      child: FormBuilder(
        key: controller.formKey,
        child: Column(
          children: [
            Text(
              'Login to your account',
              style: AppTextStyles.headlineMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.xs.h),
            Text(
              'Enter your credentials to continue your journey',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
            SizedBox(height: 13.h),
            Obx(
              () => ContactMethodToggle(
                selected: controller.method.value,
                onChanged: controller.selectMethod,
              ),
            ),
            SizedBox(height: 29.h),
            const _LoginFields(),
            SizedBox(height: AppSpacing.md.h),
            const OrDivider(text: 'Or, Login with'),
            SizedBox(height: 11.h),
            Obx(
              () => SocialAuthButtons(
                onSelected: controller.socialLogin,
                isLoading: controller.isSocialLoading.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginFields extends GetView<LoginController> {
  const _LoginFields();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(
          () => controller.method.value == ContactMethod.email
              ? CustomTextField(
                  key: const ValueKey(LoginFields.email),
                  name: LoginFields.email,
                  label: 'Email Address',
                  isRequired: true,
                  hint: 'hello@example.com',
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.email(),
                )
              : CustomTextField(
                  key: const ValueKey(LoginFields.phone),
                  name: LoginFields.phone,
                  label: 'Phone Number',
                  isRequired: true,
                  hint: '+880 1XXX XXXXXX',
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.phone(),
                ),
        ),
        SizedBox(height: 17.h),
        CustomTextField(
          name: LoginFields.password,
          label: 'Password',
          hint: '••••••••',
          isPassword: true,
          textInputAction: TextInputAction.done,
          validator: AppValidators.password(),
          onSubmitted: (_) => controller.login(),
        ),
        SizedBox(height: AppSpacing.xs.h),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: controller.goToForgotPassword,
            child: Text('Forgot password?', style: AppTextStyles.labelSmall),
          ),
        ),
        SizedBox(height: 17.h),
        Obx(
          () => GestureDetector(
            onTap: controller.toggleRememberMe,
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                SizedBox.square(
                  dimension: 20.r,
                  child: Checkbox(
                    value: controller.rememberMe.value,
                    onChanged: (value) => controller.toggleRememberMe(value: value),
                  ),
                ),
                SizedBox(width: AppSpacing.sm.w),
                Text('Remember Me', style: AppTextStyles.bodyMediumStrong),
              ],
            ),
          ),
        ),
        SizedBox(height: 17.h),
        Obx(
          () => CustomButton(
            label: 'Login',
            size: CustomButtonSize.medium,
            isLoading: controller.isSubmitting.value,
            onPressed: controller.login,
          ),
        ),
      ],
    );
  }
}
