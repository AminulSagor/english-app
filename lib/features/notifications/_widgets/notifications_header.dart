import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';

/// Glass header with back arrow, gradient title and "Mark all as read".
class NotificationsHeader extends StatelessWidget {
  const NotificationsHeader({required this.onMarkAllRead, super.key});

  /// Null hides the action (nothing unread).
  final VoidCallback? onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppPalette.glass,
        boxShadow: [BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 24), blurRadius: 40)],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg.w,
            AppSpacing.xs.h,
            AppSpacing.lg.w,
            AppSpacing.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pull the 48px tap target left so the arrow lines up with the title.
              Transform.translate(offset: Offset(-12.w, 0), child: const AppBackButton()),
              Row(
                children: [
                  ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: AppPalette.titleGradient.createShader,
                    child: Text(
                      'Notifications',
                      style: AppTextStyles.headlineStrong.copyWith(letterSpacing: -0.6),
                    ),
                  ),
                  const Spacer(),
                  if (onMarkAllRead != null)
                    TextButton(
                      onPressed: onMarkAllRead,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 6.h),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Mark all as read',
                        style: AppTextStyles.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppPalette.primaryMid,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
