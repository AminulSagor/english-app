import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/profile/models/language_choice_model.dart';

/// White row with a checkbox; selected rows get a purple outline.
class LanguageCheckTile extends StatelessWidget {
  const LanguageCheckTile({
    required this.language,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final LanguageChoiceModel language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.md.r);
    return Material(
      color: AppPalette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: isSelected
            ? const BorderSide(color: AppPalette.primaryMid, width: 1.5)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.sm.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.displayName,
                      style: AppTextStyles.titleSmall.copyWith(
                        color: isSelected ? AppPalette.primaryMid : AppPalette.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (language.note.isNotEmpty)
                      Text(language.note, style: AppTextStyles.bodyTiny),
                  ],
                ),
              ),
              Icon(
                isSelected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                size: 22.r,
                color: isSelected ? AppPalette.primaryMid : AppPalette.textHint,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
