import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// "Report Room" and "Leave Room" buttons at the bottom of Room Details.
class RoomDangerActions extends StatelessWidget {
  const RoomDangerActions({required this.onReport, required this.onLeave, super.key});

  final VoidCallback onReport;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _DangerButton(
          label: 'Report Room',
          icon: Icons.error_outline,
          fill: AppPalette.surfaceHighest,
          onTap: onReport,
        ),
        SizedBox(height: AppSpacing.md.h),
        _DangerButton(
          label: 'Leave Room',
          icon: Icons.logout,
          border: AppPalette.live.withValues(alpha: 0.3),
          onTap: onLeave,
        ),
      ],
    );
  }
}

class _DangerButton extends StatelessWidget {
  const _DangerButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.fill,
    this.border,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? fill;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.full);
    return Material(
      color: fill ?? Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: border == null ? BorderSide.none : BorderSide(color: border!, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.md.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18.r, color: AppPalette.live),
              SizedBox(width: AppSpacing.xs.w),
              Text(label, style: AppTextStyles.titleSmall.copyWith(color: AppPalette.live)),
            ],
          ),
        ),
      ),
    );
  }
}
