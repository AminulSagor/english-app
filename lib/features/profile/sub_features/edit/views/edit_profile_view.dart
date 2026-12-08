import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/profile/_widgets/form_action_bar.dart';
import 'package:vanglish/features/profile/_widgets/section_heading.dart';
import 'package:vanglish/features/profile/sub_features/edit/_widgets/photo_editor_card.dart';
import 'package:vanglish/features/profile/sub_features/edit/controllers/edit_profile_controller.dart';

/// Figma "Modify Profile".
class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.caption.copyWith(color: AppPalette.textSecondary);
    final profile = controller.original;
    return Scaffold(
      bottomNavigationBar: Obx(
        () => FormActionBar(
          saveLabel: 'Save Changes',
          isSaving: controller.isSaving.value,
          onSave: controller.save,
          onCancel: controller.cancel,
        ),
      ),
      body: Column(
        children: [
          AppTopBar(
            title: 'Modify Profile',
            trailing: TextButton(onPressed: controller.reset, child: const Text('Reset')),
          ),
          Expanded(
            child: FormBuilder(
              key: controller.formKey,
              child: ListView(
                padding: EdgeInsets.all(AppSpacing.md.r),
                children: [
                  Obx(
                    () => PhotoEditorCard(
                      image: profile.avatar,
                      zoom: controller.zoom.value,
                      minZoom: EditProfileController.minZoom,
                      maxZoom: EditProfileController.maxZoom,
                      onZoomChanged: controller.setZoom,
                      onZoomIn: controller.zoomIn,
                      onZoomOut: controller.zoomOut,
                      onPinchStart: controller.startPinch,
                      onPinchUpdate: controller.updatePinch,
                      onChoosePhoto: controller.choosePhoto,
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg.h),
                  const SectionHeading(
                    title: 'Modify Profile Picture and Name',
                    subtitle:
                        'Update your avatar, display name, and handle shown across '
                        '${AppConstants.appName} studio rooms.',
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  Text('DISPLAY NAME', style: label),
                  SizedBox(height: AppSpacing.xs.h),
                  CustomTextField(
                    name: EditProfileFields.name,
                    initialValue: profile.fullName,
                    fillColor: AppPalette.surface,
                    textInputAction: TextInputAction.next,
                    validator: FormBuilderValidators.compose([
                      AppValidators.required(message: 'Enter your display name.'),
                      FormBuilderValidators.maxLength(40),
                    ]),
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  Text('HANDLE', style: label),
                  SizedBox(height: AppSpacing.xs.h),
                  CustomTextField(
                    name: EditProfileFields.handle,
                    initialValue: profile.handle,
                    prefixText: '@ ',
                    fillColor: AppPalette.surface,
                    textInputAction: TextInputAction.done,
                    validator: FormBuilderValidators.compose([
                      AppValidators.required(message: 'Choose a handle.'),
                      FormBuilderValidators.match(
                        RegExp(r'^[a-zA-Z0-9_]{3,20}$'),
                        errorText: 'Use 3-20 letters, numbers or underscores.',
                      ),
                    ]),
                  ),
                  SizedBox(height: AppSpacing.xs.h),
                  Text(
                    'Other speakers can find and mention you using this handle.',
                    style: AppTextStyles.bodyTiny,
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
