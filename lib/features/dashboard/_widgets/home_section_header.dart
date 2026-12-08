import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Section title row, e.g. "Active Now ........ View All".
class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({required this.title, super.key, this.titleTrailing, this.action});

  final String title;

  /// Small widget right after the title (e.g. a dot).
  final Widget? titleTrailing;

  /// Widget at the far right (e.g. "View All" or arrows).
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w),
      child: Row(
        children: [
          Text(title, style: AppTextStyles.titleButton),
          if (titleTrailing != null) ...[SizedBox(width: 9.w), titleTrailing!],
          const Spacer(),
          ?action,
        ],
      ),
    );
  }
}
