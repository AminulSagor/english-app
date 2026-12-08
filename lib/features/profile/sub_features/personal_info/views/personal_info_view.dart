import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/location_data.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/app_dropdown.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/profile/_widgets/form_action_bar.dart';
import 'package:vanglish/features/profile/_widgets/profile_card.dart';
import 'package:vanglish/features/profile/_widgets/section_heading.dart';
import 'package:vanglish/features/profile/sub_features/personal_info/controllers/personal_info_controller.dart';

/// Figma "Personal Information".
class PersonalInfoView extends GetView<PersonalInfoController> {
  const PersonalInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.caption.copyWith(color: AppPalette.textSecondary);
    final fill = AppPalette.surfaceHighest.withValues(alpha: 0.6);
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
          const AppTopBar(title: 'Personal Information'),
          Expanded(
            child: FormBuilder(
              key: controller.formKey,
              child: ListView(
                padding: EdgeInsets.all(AppSpacing.md.r),
                children: [
                  const SectionHeading(
                    title: 'Location & Contact',
                    subtitle:
                        'Keep your region and contact details up to date for room '
                        'recommendations and account recovery.',
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  ProfileCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(
                          () => Column(
                            children: [
                              AppDropdown(
                                label: 'COUNTRY',
                                items: LocationData.countries,
                                value: controller.country.value,
                                onChanged: controller.setCountry,
                              ),
                              if (controller.hasDivisions) ...[
                                SizedBox(height: AppSpacing.md.h),
                                Row(
                                  children: [
                                    Expanded(
                                      child: AppDropdown(
                                        label: 'DIVISION',
                                        items: LocationData.divisions,
                                        value: controller.division.value,
                                        onChanged: controller.setDivision,
                                      ),
                                    ),
                                    SizedBox(width: AppSpacing.sm.w),
                                    Expanded(
                                      child: AppDropdown(
                                        label: 'DISTRICT',
                                        items: LocationData.districtsOf(controller.division.value),
                                        value: controller.district.value,
                                        onChanged: controller.setDistrict,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(height: AppSpacing.md.h),
                        Text('EMAIL ADDRESS', style: label),
                        SizedBox(height: AppSpacing.xxs.h),
                        CustomTextField(
                          name: PersonalInfoFields.email,
                          initialValue: controller.original.email,
                          fillColor: fill,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: AppValidators.email(),
                        ),
                        SizedBox(height: AppSpacing.md.h),
                        Text('PHONE NUMBER', style: label),
                        SizedBox(height: AppSpacing.xxs.h),
                        CustomTextField(
                          name: PersonalInfoFields.phone,
                          initialValue: controller.original.phone,
                          fillColor: fill,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.done,
                          validator: AppValidators.phone(),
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
