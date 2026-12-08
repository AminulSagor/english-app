import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// "Don't have an account? Sign Up" style footer.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    required this.prompt,
    required this.action,
    required this.onTap,
    super.key,
    this.large = false,
  });

  final String prompt;
  final String action;
  final VoidCallback onTap;

  /// 16pt text (sign-up) instead of 14pt (login).
  final bool large;

  @override
  Widget build(BuildContext context) {
    final base = large ? AppTextStyles.bodyLarge : AppTextStyles.bodyMediumStrong;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(prompt, style: base.copyWith(color: AppPalette.textSecondary)),
        SizedBox(width: AppSpacing.xxs.w),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: base.copyWith(
              color: large ? AppPalette.primaryMid : AppPalette.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
