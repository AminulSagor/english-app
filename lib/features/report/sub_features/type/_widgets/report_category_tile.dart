import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/report/_widgets/report_category_style.dart';
import 'package:vanglish/features/report/models/report_category.dart';

/// White pill row: coloured icon circle, label, chevron.
class ReportCategoryTile extends StatelessWidget {
  const ReportCategoryTile({
    required this.category,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final ReportCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    return Material(
      color: AppPalette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: isSelected ? AppPalette.primaryMid : AppPalette.surface,
          width: 1.5,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.md.h),
          child: Row(
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(category.icon, size: 22.r, color: category.color),
              ),
              SizedBox(width: AppSpacing.md.w),
              Expanded(child: Text(category.label, style: AppTextStyles.titleMedium)),
              Icon(
                isSelected ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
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
