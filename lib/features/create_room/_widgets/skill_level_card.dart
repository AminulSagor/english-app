import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/create_room/models/skill_level.dart';

/// Icon for each [SkillLevel].
extension SkillLevelIcon on SkillLevel {
  IconData get icon => switch (this) {
    SkillLevel.beginner => Icons.sentiment_satisfied_alt_rounded,
    SkillLevel.intermediate => Icons.trending_up_rounded,
    SkillLevel.advanced => Icons.school_outlined,
  };
}

/// Radio card for a skill level.
class SkillLevelCard extends StatelessWidget {
  const SkillLevelCard({
    required this.level,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final SkillLevel level;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card.r);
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
          padding: EdgeInsets.all(AppSpacing.md.r),
          child: Row(
            children: [
              Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                  color: isSelected ? AppPalette.primaryMid : AppPalette.navActiveBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  level.icon,
                  size: 22.r,
                  color: isSelected ? AppPalette.onPrimary : AppPalette.primaryMid,
                ),
              ),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(level.label, style: AppTextStyles.titleMedium),
                    SizedBox(height: 2.h),
                    Text(
                      level.description,
                      style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.xs.w),
              Icon(
                isSelected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                size: 24.r,
                color: isSelected ? AppPalette.primaryMid : AppPalette.textHint,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
