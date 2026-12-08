import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/profile/_widgets/form_action_bar.dart';
import 'package:vanglish/features/profile/_widgets/profile_card.dart';
import 'package:vanglish/features/profile/_widgets/section_heading.dart';
import 'package:vanglish/features/profile/sub_features/password/controllers/change_password_controller.dart';

/// Figma "Change Password".
class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.caption.copyWith(color: AppPalette.textSecondary);
    final fill = AppPalette.surfaceHighest.withValues(alpha: 0.6);
    final gap = SizedBox(height: AppSpacing.md.h);
    final labelGap = SizedBox(height: AppSpacing.xxs.h);
    return Scaffold(
      bottomNavigationBar: Obx(
        () => FormActionBar(
          saveLabel: 'Save Password',
          isSaving: controller.isSaving.value,
          onSave: controller.save,
          onCancel: controller.cancel,
        ),
      ),
      body: Column(
        children: [
          const AppTopBar(title: 'Change Password'),
          Expanded(
            child: FormBuilder(
              key: controller.formKey,
              child: ListView(
                padding: EdgeInsets.all(AppSpacing.md.r),
                children: [
                  const SectionHeading(
                    title: 'Update Password',
                    subtitle:
                        'Choose a strong password with at least '
                        '${AppConstants.passwordMinLength} characters to keep your account secure.',
                  ),
                  gap,
                  ProfileCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CURRENT PASSWORD', style: label),
                        labelGap,
                        CustomTextField(
                          name: ChangePasswordFields.current,
                          hint: 'Enter your current password',
                          isPassword: true,
                          fillColor: fill,
                          textInputAction: TextInputAction.next,
                          validator: AppValidators.required(
                            message: 'Enter your current password.',
                          ),
                        ),
                        gap,
                        Text('NEW PASSWORD', style: label),
                        labelGap,
                        CustomTextField(
                          name: ChangePasswordFields.next,
                          hint: 'Enter new password',
                          isPassword: true,
                          fillColor: fill,
                          textInputAction: TextInputAction.next,
                          validator: AppValidators.password(),
                        ),
                        gap,
                        Text('CONFIRM NEW PASSWORD', style: label),
                        labelGap,
                        CustomTextField(
                          name: ChangePasswordFields.confirm,
                          hint: 'Re-enter new password',
                          isPassword: true,
                          fillColor: fill,
                          textInputAction: TextInputAction.done,
                          validator: AppValidators.matches(() => controller.newPassword),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
