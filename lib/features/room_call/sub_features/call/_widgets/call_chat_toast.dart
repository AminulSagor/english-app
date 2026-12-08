import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Latest chat message floating above the controls.
class CallChatToast extends StatelessWidget {
  const CallChatToast({
    required this.sender,
    required this.text,
    required this.onTap,
    required this.onDismiss,
    super.key,
  });

  final String sender;
  final String text;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg.r);
    return Material(
      color: AppPalette.glass,
      borderRadius: radius,
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.md.w,
            AppSpacing.sm.h,
            AppSpacing.xxs.w,
            AppSpacing.sm.h,
          ),
          child: Row(
            children: [
              Icon(Icons.chat_bubble_rounded, size: 18.r, color: AppPalette.primaryMid),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '$sender: ', style: AppTextStyles.titleSmall),
                      TextSpan(text: text, style: AppTextStyles.bodyMedium),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: onDismiss,
                tooltip: 'Dismiss',
                visualDensity: VisualDensity.compact,
                icon: Icon(Icons.close_rounded, size: 18.r, color: AppPalette.textHint),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
