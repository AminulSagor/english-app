import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Large title and grey subtitle at the top of each step.
class StepHeading extends StatelessWidget {
  const StepHeading({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(title, maxLines: 1, style: AppTextStyles.displaySmall),
        ),
        SizedBox(height: AppSpacing.xs.h),
        Text(subtitle, style: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textSecondary)),
      ],
    );
  }
}
