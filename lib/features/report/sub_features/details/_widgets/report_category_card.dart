import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/report/_widgets/report_category_style.dart';
import 'package:vanglish/features/report/models/report_category.dart';

/// White card showing the category picked on the previous screen.
class ReportCategoryCard extends StatelessWidget {
  const ReportCategoryCard({required this.category, super.key});

  final ReportCategory category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('REPORT CATEGORY', style: AppTextStyles.labelCaps),
          SizedBox(height: AppSpacing.sm.h),
          Row(
            children: [
              Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.sm.r),
                ),
                child: Icon(category.icon, size: 24.r, color: category.color),
              ),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(category.label, style: AppTextStyles.titleLarge),
                    Text(
                      'Selected via initial report menu',
                      style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
