import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';

/// Pill-and-dots page indicator for onboarding.
class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({required this.count, required this.current, super.key});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            width: (i == current ? 32 : 8).w,
            height: 8.h,
            decoration: BoxDecoration(
              color: i == current ? null : AppPalette.indicatorInactive,
              gradient: i == current ? AppPalette.primaryGradient : null,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
          ),
      ],
    );
  }
}
