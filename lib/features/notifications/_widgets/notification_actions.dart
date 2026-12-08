import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// Small pill button on notification cards ("Join", "Dismiss", "Reply").
class NotificationActionButton extends StatelessWidget {
  const NotificationActionButton({
    required this.label,
    required this.onTap,
    super.key,
    this.primary = false,
    this.icon,
    this.labelColor,
  });

  final String label;
  final VoidCallback onTap;

  /// Purple gradient instead of grey.
  final bool primary;
  final String? icon;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.full);
    final textColor = labelColor ?? (primary ? AppPalette.surface : AppPalette.textSecondary);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        color: primary ? null : AppPalette.surfaceHighest,
        gradient: primary ? AppPalette.primaryDiagonalGradient : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w, vertical: 10.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  AppSvgIcon(icon!, width: 10.5, height: 8.2),
                  SizedBox(width: AppSpacing.xs.w),
                ],
                Text(label, style: AppTextStyles.titleSmall.copyWith(color: textColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
