import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Pop-up after long-pressing a message: Copy Text, Reply, Report Message.
class MessageOptionsDialog extends StatelessWidget {
  const MessageOptionsDialog({
    required this.onCopy,
    required this.onReply,
    required this.onReport,
    super.key,
    this.canReport = true,
  });

  final VoidCallback onCopy;
  final VoidCallback onReply;
  final VoidCallback onReport;

  /// Hidden for the user's own messages.
  final bool canReport;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppPalette.surface,
      insetPadding: EdgeInsets.symmetric(horizontal: 110.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.xs.h, horizontal: AppSpacing.xs.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Option(icon: Icons.content_copy_outlined, label: 'Copy Text', onTap: onCopy),
            _Option(icon: Icons.reply, label: 'Reply', onTap: onReply),
            if (canReport) ...[
              Divider(height: AppSpacing.md.h, indent: AppSpacing.sm.w, endIndent: AppSpacing.sm.w),
              _Option(
                icon: Icons.flag_outlined,
                label: 'Report Message',
                color: AppPalette.live,
                onTap: onReport,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppPalette.primaryMid,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isDanger = color == AppPalette.live;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 10.h),
        child: Row(
          children: [
            Icon(icon, size: 20.r, color: color),
            SizedBox(width: AppSpacing.sm.w),
            Text(
              label,
              style: AppTextStyles.bodyMediumStrong.copyWith(
                color: isDanger ? color : AppPalette.textPrimary,
                fontWeight: isDanger ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
