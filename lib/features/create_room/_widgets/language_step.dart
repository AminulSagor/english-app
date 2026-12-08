import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/models/language_option_model.dart';
import 'package:vanglish/features/create_room/_widgets/language_tile.dart';
import 'package:vanglish/features/create_room/_widgets/step_heading.dart';

/// Step 1: "Select Language".
class LanguageStep extends GetView<CreateRoomController> {
  const LanguageStep({super.key});

  static final List<LanguageOptionModel> _skeleton = List.generate(
    5,
    (i) => LanguageOptionModel(code: 'xx', name: 'Language', isRecommended: i < 2),
  );

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg.w,
        AppSpacing.lg.h,
        AppSpacing.lg.w,
        AppSpacing.xl.h,
      ),
      children: [
        const StepHeading(
          title: 'Select Language',
          subtitle: 'Which language will be spoken in your digital studio?',
        ),
        SizedBox(height: AppSpacing.lg.h),
        AppSearchField(
          hint: 'Search languages...',
          fillColor: AppPalette.surfaceHighest,
          onChanged: controller.onLanguageQueryChanged,
        ),
        SizedBox(height: AppSpacing.lg.h),
        Obx(() {
          final isLoading = controller.isLoading.value;
          final recommended = isLoading
              ? _skeleton.take(2).toList()
              : controller.recommendedLanguages;
          final others = isLoading ? _skeleton.skip(2).toList() : controller.otherLanguages;
          final selected = controller.selectedLanguage.value;
          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (recommended.isNotEmpty) ...[
                  Row(
                    children: [
                      Icon(Icons.auto_awesome_rounded, size: 14.r, color: AppPalette.primaryMid),
                      SizedBox(width: AppSpacing.xs.w),
                      Text(
                        'RECOMMENDED',
                        style: AppTextStyles.labelCaps.copyWith(color: AppPalette.primaryMid),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  ..._tiles(recommended, selected),
                  SizedBox(height: AppSpacing.sm.h),
                ],
                if (others.isNotEmpty) ...[
                  Text('ALL LANGUAGES', style: AppTextStyles.labelCaps),
                  SizedBox(height: AppSpacing.sm.h),
                  ..._tiles(others, selected),
                ],
                if (!isLoading && recommended.isEmpty && others.isEmpty)
                  Text('No languages match your search.', style: AppTextStyles.bodyMedium),
              ],
            ),
          );
        }),
      ],
    );
  }

  List<Widget> _tiles(List<LanguageOptionModel> items, LanguageOptionModel? selected) => [
    for (final language in items)
      Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
        child: LanguageTile(
          language: language,
          isSelected: language.code == selected?.code,
          onTap: () => controller.selectLanguage(language),
        ),
      ),
  ];
}
