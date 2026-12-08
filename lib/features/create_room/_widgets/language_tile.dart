import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_tag.dart';
import 'package:vanglish/features/create_room/models/language_option_model.dart';

/// Pill row for a language; the selected one turns purple with a check.
class LanguageTile extends StatelessWidget {
  const LanguageTile({
    required this.language,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final LanguageOptionModel language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    final badgeColor = AppTag.languageColor(language.name);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: isSelected ? null : AppPalette.surface,
        gradient: isSelected ? AppPalette.primaryDiagonalGradient : null,
        borderRadius: radius,
        boxShadow: isSelected
            ? const [
                BoxShadow(color: AppPalette.primaryShadow, blurRadius: 20, offset: Offset(0, 8)),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: AppSpacing.sm.h),
            child: Row(
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? AppPalette.surface : badgeColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    language.code.toUpperCase(),
                    style: AppTextStyles.labelTiny.copyWith(color: badgeColor),
                  ),
                ),
                SizedBox(width: AppSpacing.md.w),
                Expanded(
                  child: Text(
                    language.name,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: isSelected ? AppPalette.onPrimary : AppPalette.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                  size: 24.r,
                  color: isSelected ? AppPalette.onPrimary : AppPalette.indicatorInactive,
                ),
                SizedBox(width: AppSpacing.xs.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
