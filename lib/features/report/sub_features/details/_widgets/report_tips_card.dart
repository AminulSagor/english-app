import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Lavender "What to include?" card with a purple left edge.
class ReportTipsCard extends StatelessWidget {
  const ReportTipsCard({super.key});

  static const _tips = [
    'What was said or done, as exactly as you can.',
    'When it happened during the session.',
    'Who else was involved, if anyone.',
    'How it affected you or other members.',
  ];

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.md.r);
    return ClipRRect(
      borderRadius: radius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppPalette.primaryLighter.withValues(alpha: 0.5),
          border: Border(
            left: BorderSide(color: AppPalette.primaryMid, width: 4.w),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lightbulb_outline_rounded, size: 22.r, color: AppPalette.primaryMid),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What to include?',
                      style: AppTextStyles.titleSmall.copyWith(color: AppPalette.primaryDeep),
                    ),
                    SizedBox(height: AppSpacing.xxs.h),
                    for (final tip in _tips)
                      Padding(
                        padding: EdgeInsets.only(top: AppSpacing.xxs.h),
                        child: Text(
                          '•  $tip',
                          style: AppTextStyles.bodySmall.copyWith(color: AppPalette.tagTextMid),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
