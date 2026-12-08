import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Small white card, e.g. "PRIVACY FOCUS / Anonymous reporting".
class ReportInfoChip extends StatelessWidget {
  const ReportInfoChip({required this.icon, required this.eyebrow, required this.label, super.key});

  final IconData icon;
  final String eyebrow;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.sm.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.md.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20.r, color: AppPalette.primaryMid),
          SizedBox(width: AppSpacing.xs.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(eyebrow, style: AppTextStyles.caption.copyWith(color: AppPalette.textHint)),
                Text(label, style: AppTextStyles.labelTiny),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
