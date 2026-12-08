import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Centered title + description used on each onboarding page.
class OnboardingTextBlock extends StatelessWidget {
  const OnboardingTextBlock({
    required this.title,
    required this.description,
    super.key,
    this.titleStyle,
    this.descriptionStyle,
  });

  /// Plain string or rich text (e.g. purple "Banglish").
  final InlineSpan title;
  final String description;
  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          title,
          textAlign: TextAlign.center,
          style: titleStyle ?? AppTextStyles.headlineLarge,
        ),
        SizedBox(height: AppSpacing.md.h),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 300.w),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: descriptionStyle ?? AppTextStyles.bodyLargeRelaxed,
          ),
        ),
      ],
    );
  }
}
