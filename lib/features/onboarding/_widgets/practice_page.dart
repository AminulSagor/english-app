import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/features/onboarding/_widgets/onboarding_text_block.dart';

/// Onboarding page 3: tall illustration card, "Practice & Progress".
class PracticePage extends StatelessWidget {
  const PracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Container(
            constraints: BoxConstraints(maxHeight: 413.h),
            decoration: BoxDecoration(
              color: AppPalette.surface,
              borderRadius: radius,
              boxShadow: [
                BoxShadow(
                  color: AppPalette.primaryMid.withValues(alpha: 0.1),
                  offset: const Offset(0, 25),
                  blurRadius: 50,
                  spreadRadius: -12,
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                Image.asset(
                  AppImages.onboardingPractice,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppPalette.primaryMid.withValues(alpha: 0.2),
                          AppPalette.primaryMid.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: AppSpacing.xxl.h),
        const OnboardingTextBlock(
          title: TextSpan(text: 'Practice & Progress'),
          description:
              'Engage in real time practice and grow your confidence with a global community.',
        ),
      ],
    );
  }
}
