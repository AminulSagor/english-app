import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Small uppercase pill, e.g. "LIVE", "BENGALI", "ADMIN", "Public".
class AppTag extends StatelessWidget {
  const AppTag({
    required this.label,
    required this.color,
    super.key,
    this.icon,
    this.showDot = false,
    this.solid = false,
    this.uppercase = true,
  });

  final String label;

  /// Text colour; the background is this colour at 10% (or 100% when [solid]).
  final Color color;
  final IconData? icon;
  final bool showDot;
  final bool solid;
  final bool uppercase;

  /// Accent colour for a language name.
  static Color languageColor(String language) => switch (language.toLowerCase()) {
    'english' => AppPalette.blue,
    'arabic' => AppPalette.green,
    'spanish' => AppPalette.coral,
    'hindi' => AppPalette.warning,
    _ => AppPalette.primaryMid,
  };

  @override
  Widget build(BuildContext context) {
    final foreground = solid ? AppPalette.surface : color;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: solid ? color : color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 4.r,
              height: 4.r,
              decoration: BoxDecoration(color: foreground, shape: BoxShape.circle),
            ),
            SizedBox(width: AppSpacing.xxs.w),
          ],
          if (icon != null) ...[
            Icon(icon, size: 11.r, color: foreground),
            SizedBox(width: AppSpacing.xxs.w),
          ],
          Text(
            uppercase ? label.toUpperCase() : label,
            style: AppTextStyles.caption.copyWith(
              color: foreground,
              letterSpacing: uppercase ? 1 : 0,
              fontSize: 9.sp,
            ),
          ),
        ],
      ),
    );
  }
}
