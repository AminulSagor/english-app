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
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/models/skill_level.dart';
import 'package:vanglish/features/create_room/_widgets/private_room_card.dart';
import 'package:vanglish/features/create_room/_widgets/skill_level_card.dart';
import 'package:vanglish/features/create_room/_widgets/step_heading.dart';

/// Step 3: "Room Settings".
class SettingsStep extends GetView<CreateRoomController> {
  const SettingsStep({super.key});

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.labelCaps;
    return FormBuilder(
      key: controller.formKey,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg.w,
          AppSpacing.lg.h,
          AppSpacing.lg.w,
          AppSpacing.xl.h,
        ),
        children: [
          const StepHeading(
            title: 'Room Settings',
            subtitle:
                'Tailor the conversation experience and control who can join your '
                '${AppConstants.appName} studio.',
          ),
          SizedBox(height: AppSpacing.lg.h),
          Text('ROOM NAME', style: label),
          SizedBox(height: AppSpacing.sm.h),
          CustomTextField(
            name: CreateRoomFields.name,
            hint: 'Enter a catchy room name...',
            fillColor: AppPalette.surface,
            initialValue: controller.roomName.value,
            textInputAction: TextInputAction.done,
            validator: FormBuilderValidators.compose([
              AppValidators.required(message: 'Give your room a name.'),
              FormBuilderValidators.minLength(AppConstants.roomNameMinLength),
              FormBuilderValidators.maxLength(AppConstants.roomNameMaxLength),
            ]),
          ),
          SizedBox(height: AppSpacing.lg.h),
          Text('SKILL LEVEL REQUIRED', style: label),
          SizedBox(height: AppSpacing.sm.h),
          Obx(
            () => Column(
              children: [
                for (final level in SkillLevel.values)
                  Padding(
                    padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
                    child: SkillLevelCard(
                      level: level,
                      isSelected: controller.skillLevel.value == level,
                      onTap: () => controller.selectSkillLevel(level),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Obx(
            () => PrivateRoomCard(
              isPrivate: controller.isPrivate.value,
              onChanged: (value) => controller.setPrivate(value: value),
            ),
          ),
        ],
      ),
    );
  }
}
