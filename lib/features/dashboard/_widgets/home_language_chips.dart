import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Grey pill filters with the selected one in purple.
class HomeLanguageChips extends StatelessWidget {
  const HomeLanguageChips({
    required this.languages,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<String> languages;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
        itemCount: languages.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.sm.w),
        itemBuilder: (_, index) {
          final language = languages[index];
          final isSelected = language == selected;
          final radius = BorderRadius.circular(AppRadius.full);
          return Align(
            alignment: Alignment.topCenter,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                boxShadow: isSelected
                    ? const [
                        BoxShadow(
                          color: AppPalette.primaryShadow,
                          offset: Offset(0, 4),
                          blurRadius: 6,
                          spreadRadius: -1,
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: isSelected ? AppPalette.primaryMid : AppPalette.surfaceHighest,
                borderRadius: radius,
                child: InkWell(
                  onTap: () => onSelected(language),
                  borderRadius: radius,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl.w,
                      vertical: AppSpacing.sm.h,
                    ),
                    child: Text(
                      language,
                      style: AppTextStyles.titleSmall.copyWith(
                        color: isSelected ? AppPalette.surface : AppPalette.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
