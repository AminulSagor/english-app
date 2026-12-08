import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Title and grey description at the top of a profile form.
class SectionHeading extends StatelessWidget {
  const SectionHeading({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleLarge),
        SizedBox(height: AppSpacing.xxs.h),
        Text(subtitle, style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary)),
      ],
    );
  }
}
