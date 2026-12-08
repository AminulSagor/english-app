import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';

/// Facebook and Google buttons side by side.
class SocialAuthButtons extends StatelessWidget {
  const SocialAuthButtons({
    required this.onSelected,
    super.key,
    this.filled = false,
    this.isLoading = false,
  });

  final ValueChanged<SocialProvider> onSelected;

  /// White filled buttons (sign-up) instead of outlined (login).
  final bool filled;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final iconSize = (filled ? 32 : 20).r;
    final background = filled ? AppPalette.surface : null;

    return Row(
      children: [
        Expanded(
          child: CustomButton(
            label: 'Facebook',
            variant: CustomButtonVariant.outline,
            size: CustomButtonSize.medium,
            backgroundColor: background,
            horizontalPadding: AppSpacing.sm,
            onPressed: isLoading ? null : () => onSelected(SocialProvider.facebook),
            leading: Image.asset(AppIcons.facebook, width: iconSize, height: iconSize),
          ),
        ),
        SizedBox(width: AppSpacing.md.w),
        Expanded(
          child: CustomButton(
            label: 'Google',
            variant: CustomButtonVariant.outline,
            size: CustomButtonSize.medium,
            backgroundColor: background,
            horizontalPadding: AppSpacing.sm,
            onPressed: isLoading ? null : () => onSelected(SocialProvider.google),
            leading: Image.asset(AppIcons.google, width: iconSize, height: iconSize),
          ),
        ),
      ],
    );
  }
}
