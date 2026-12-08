import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// One row of a settings group; [isDestructive] turns it red.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
    this.subtitle,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppPalette.error : AppPalette.primaryMid;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.sm.h),
        child: Row(
          children: [
            Icon(icon, size: 20.r, color: color),
            SizedBox(width: AppSpacing.sm.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.titleSmall.copyWith(
                      color: isDestructive ? AppPalette.error : AppPalette.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) Text(subtitle!, style: AppTextStyles.bodyTiny),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20.r,
              color: isDestructive ? AppPalette.error : AppPalette.textHint,
            ),
          ],
        ),
      ),
    );
  }
}

/// White card holding settings rows, with an optional caps label above.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.children, super.key, this.label});

  final String? label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Padding(
            padding: EdgeInsets.only(left: AppSpacing.xxs.w),
            child: Text(
              label!,
              style: AppTextStyles.caption.copyWith(color: AppPalette.textSecondary),
            ),
          ),
          SizedBox(height: AppSpacing.xs.h),
        ],
        Container(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xxs.h),
          decoration: BoxDecoration(
            color: AppPalette.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg.r),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}
