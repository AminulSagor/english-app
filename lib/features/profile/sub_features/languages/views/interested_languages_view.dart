import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/features/profile/_widgets/form_action_bar.dart';
import 'package:vanglish/features/profile/_widgets/section_heading.dart';
import 'package:vanglish/features/profile/models/language_choice_model.dart';
import 'package:vanglish/features/profile/sub_features/languages/_widgets/language_check_tile.dart';
import 'package:vanglish/features/profile/sub_features/languages/controllers/interested_languages_controller.dart';

/// Figma "Language" (interested languages).
class InterestedLanguagesView extends GetView<InterestedLanguagesController> {
  const InterestedLanguagesView({super.key});

  static final List<LanguageChoiceModel> _skeleton = List.generate(
    5,
    (i) => LanguageChoiceModel(
      code: 'xx$i',
      nativeName: 'Language',
      englishName: 'Language',
      note: 'Interface',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
        () => FormActionBar(
          saveLabel: 'Save Language',
          isSaving: controller.isSaving.value,
          onSave: controller.save,
          onCancel: controller.cancel,
        ),
      ),
      body: Column(
        children: [
          const AppTopBar(title: 'Language'),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final options = isLoading ? _skeleton : controller.visibleOptions;
              final selected = controller.selectedCodes.toList();
              return ListView(
                padding: EdgeInsets.all(AppSpacing.md.r),
                children: [
                  const SectionHeading(
                    title: 'Choose Language',
                    subtitle: 'Select the language you are interested in learning.',
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  AppSearchField(
                    hint: 'Search languages...',
                    onChanged: controller.onSearchChanged,
                  ),
                  if (controller.selectedOptions.isNotEmpty) ...[
                    SizedBox(height: AppSpacing.sm.h),
                    Wrap(
                      spacing: AppSpacing.xs.w,
                      runSpacing: AppSpacing.xs.h,
                      children: [
                        for (final option in controller.selectedOptions)
                          InputChip(
                            label: Text(option.displayName),
                            labelStyle: AppTextStyles.labelTiny.copyWith(
                              color: AppPalette.primaryMid,
                            ),
                            backgroundColor: AppPalette.navActiveBackground,
                            side: BorderSide.none,
                            shape: const StadiumBorder(),
                            deleteIcon: Icon(Icons.close_rounded, size: 14.r),
                            deleteIconColor: AppPalette.primaryMid,
                            onDeleted: () => controller.toggle(option.code),
                          ),
                      ],
                    ),
                  ],
                  SizedBox(height: AppSpacing.md.h),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      children: [
                        for (final option in options)
                          Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
                            child: LanguageCheckTile(
                              language: option,
                              isSelected: selected.contains(option.code),
                              onTap: () => controller.toggle(option.code),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (!isLoading && controller.canShowMore)
                    Center(
                      child: TextButton.icon(
                        onPressed: controller.showMore,
                        icon: const Icon(Icons.keyboard_arrow_down_rounded),
                        label: const Text('See more'),
                      ),
                    ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
