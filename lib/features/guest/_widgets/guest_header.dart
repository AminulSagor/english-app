import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_logo.dart';

/// Top bar: logo on the left, "Log In" pill on the right.
class GuestHeader extends StatelessWidget {
  const GuestHeader({required this.onLogin, super.key});

  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w, vertical: AppSpacing.md.h),
      decoration: BoxDecoration(
        color: AppPalette.glass,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(15.r)),
        boxShadow: [
          BoxShadow(
            color: AppPalette.textPrimary.withValues(alpha: 0.04),
            offset: const Offset(0, 4),
            blurRadius: 24,
          ),
        ],
      ),
      child: Row(
        children: [
          const AppLogo(size: 36),
          const Spacer(),
          Material(
            color: AppPalette.surfaceHighest,
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: InkWell(
              onTap: onLogin,
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.md.w,
                  vertical: AppSpacing.xs.h,
                ),
                child: Text(
                  'Log In',
                  style: AppTextStyles.titleSmall.copyWith(color: AppPalette.textSecondary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
