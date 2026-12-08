import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// "← Back to Login" text link with an icon.
class BackToLoginLink extends StatelessWidget {
  const BackToLoginLink({
    required this.icon,
    required this.onTap,
    super.key,
    this.color = AppPalette.textSecondary,
    this.iconWidth = 15,
    this.iconHeight = 10,
  });

  final String icon;
  final VoidCallback onTap;
  final Color color;
  final double iconWidth;
  final double iconHeight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: AppSpacing.xxs.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSvgIcon(icon, width: iconWidth, height: iconHeight, color: color),
            SizedBox(width: AppSpacing.xs.w),
            Text('Back to Login', style: AppTextStyles.titleMedium.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
