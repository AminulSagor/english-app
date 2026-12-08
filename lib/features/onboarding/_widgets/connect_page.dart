import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/features/onboarding/_widgets/onboarding_text_block.dart';

/// Onboarding page 2: illustration card, "Connect through Language".
class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);

    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: AppPalette.surface,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: AppPalette.textPrimary.withValues(alpha: 0.08),
              offset: const Offset(0, 24),
              blurRadius: 48,
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: AppPalette.primaryLight.withValues(alpha: 0.1),
              padding: EdgeInsets.fromLTRB(32.w, 32.h, 32.w, 0),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50.r),
                    child: Image.asset(
                      AppImages.onboardingConnect,
                      width: double.infinity,
                      height: 260.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: -8.h,
                    right: -8.w,
                    child: const _GlassChip(
                      leading: AppSvgIcon(AppIcons.globe, width: 18, height: 18),
                      label: 'LIVE NOW',
                    ),
                  ),
                  Positioned(
                    bottom: 16.h,
                    left: -8.w,
                    child: const _GlassChip(label: 'Join 2.4k others', small: true),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(40.w, 32.h, 40.w, AppSpacing.xxl.h),
              child: const OnboardingTextBlock(
                title: TextSpan(text: 'Connect through\nLanguage'),
                description:
                    'Join live rooms and practice with peers globally. Real conversations for real progress.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassChip extends StatelessWidget {
  const _GlassChip({required this.label, this.leading, this.small = false});

  final String label;
  final Widget? leading;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: (small ? 17 : 18).w, vertical: (small ? 12 : 8).h),
      decoration: BoxDecoration(
        color: AppPalette.surface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: AppPalette.surface.withValues(alpha: 0.4)),
        boxShadow: const [
          BoxShadow(color: AppPalette.shadowSoft, offset: Offset(0, 6), blurRadius: 12),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, SizedBox(width: 9.w)],
          Text(
            label,
            style: small
                ? AppTextStyles.caption.copyWith(
                    color: AppPalette.secondary,
                    fontWeight: FontWeight.w500,
                  )
                : AppTextStyles.labelCaps.copyWith(color: AppPalette.primaryMid, letterSpacing: 0),
          ),
        ],
      ),
    );
  }
}
