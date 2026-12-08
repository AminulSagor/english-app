import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';

/// Purple "Get 50% off Premium" promo card.
class PremiumOfferCard extends StatelessWidget {
  const PremiumOfferCard({required this.onUpgrade, super.key});

  final VoidCallback onUpgrade;

  // Greyscale matrix: Figma blends the crown with "saturation" to drop its colour.
  static const List<double> _greyscale = [
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0,
  ];

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    return Container(
      constraints: BoxConstraints(minHeight: 171.h),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: AppPalette.primaryDiagonalGradient,
        boxShadow: const [
          BoxShadow(color: AppPalette.primaryShadow, offset: Offset(0, 20), blurRadius: 40),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            Positioned(
              top: -40.r,
              right: -40.r,
              child: GlowBlob(
                size: 192,
                color: AppPalette.surface.withValues(alpha: 0.1),
                blur: 64,
              ),
            ),
            Positioned(
              top: 24.h,
              right: 32.w,
              child: Opacity(
                opacity: 0.4,
                child: ColorFiltered(
                  colorFilter: const ColorFilter.matrix(_greyscale),
                  child: Image.asset(AppImages.premiumCrown, width: 80.r, height: 80.r),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w, vertical: AppSpacing.md.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LIMITED OFFER', style: AppTextStyles.eyebrow),
                  SizedBox(height: AppSpacing.xxs.h),
                  Text('Get 50% off Premium\nMembership', style: AppTextStyles.headlineSmall),
                  SizedBox(height: AppSpacing.md.h),
                  _UpgradeButton(onTap: onUpgrade),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UpgradeButton extends StatelessWidget {
  const _UpgradeButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: AppPalette.shadowSoft,
            offset: Offset(0, 10),
            blurRadius: 15,
            spreadRadius: -3,
          ),
        ],
      ),
      child: Material(
        color: AppPalette.surface,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w, vertical: AppSpacing.sm.h),
            child: Text(
              'Upgrade Now',
              style: AppTextStyles.titleMedium.copyWith(color: AppPalette.primaryMid),
            ),
          ),
        ),
      ),
    );
  }
}
