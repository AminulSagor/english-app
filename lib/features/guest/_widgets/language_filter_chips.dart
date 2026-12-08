import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Horizontal language filter chips ("All", "English", ...).
class LanguageFilterChips extends StatelessWidget {
  const LanguageFilterChips({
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
      height: 60.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
        itemCount: languages.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.md.w),
        itemBuilder: (context, index) {
          final language = languages[index];
          return Center(
            child: _FilterChip(
              label: language,
              isSelected: language == selected,
              onTap: () => onSelected(language),
            ),
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg.r);
    return Material(
      color: isSelected ? AppPalette.primaryMid : AppPalette.surface,
      borderRadius: radius,
      elevation: isSelected ? 3 : 0.5,
      shadowColor: AppPalette.shadowSoft,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w, vertical: AppSpacing.sm.h),
          child: Text(
            label,
            style: AppTextStyles.titleSmall.copyWith(
              color: isSelected ? AppPalette.onPrimary : AppPalette.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
