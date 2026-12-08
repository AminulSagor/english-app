import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// "—— OR, LOGIN WITH ——" divider.
class OrDivider extends StatelessWidget {
  const OrDivider({required this.text, super.key, this.textColor});

  final String text;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
          child: Text(text.toUpperCase(), style: AppTextStyles.overline.copyWith(color: textColor)),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
