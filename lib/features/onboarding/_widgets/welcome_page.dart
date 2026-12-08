import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_logo.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/onboarding/_widgets/onboarding_text_block.dart';

/// Onboarding page 1: logo in a glass sphere, "Welcome to Banglish".
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 288.r,
          height: 288.r,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                width: 256.r,
                height: 256.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppPalette.surface.withValues(alpha: 0.7),
                  border: Border.all(color: AppPalette.surface.withValues(alpha: 0.3)),
                ),
                alignment: Alignment.center,
                child: const AppLogo(size: 256),
              ),
              Positioned(
                top: -16.r,
                right: -8.r,
                child: GlowBlob(
                  size: 64,
                  color: AppPalette.primaryLighter,
                  blur: 4,
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      AppPalette.primaryLighter.withValues(alpha: 0.6),
                      AppPalette.primaryMid.withValues(alpha: 0.6),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 32.r,
                left: -16.r,
                child: GlowBlob(
                  size: 48,
                  color: AppPalette.coral,
                  blur: 12,
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      AppPalette.coral.withValues(alpha: 0.4),
                      AppPalette.rose.withValues(alpha: 0.4),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 44.h),
        OnboardingTextBlock(
          title: TextSpan(
            text: 'Welcome to\n',
            children: [
              TextSpan(
                text: 'Banglish',
                style: AppTextStyles.hero.copyWith(color: AppPalette.primaryMid),
              ),
            ],
          ),
          titleStyle: AppTextStyles.hero.copyWith(height: 45 / 36),
          description: 'Master the bridge between languages through high end digital learning.',
          descriptionStyle: AppTextStyles.bodyXLarge.copyWith(height: 29.25 / 18),
        ),
      ],
    );
  }
}
