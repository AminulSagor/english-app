import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Grey pill dropdown with a small caps label above, e.g. "COUNTRY".
class AppDropdown extends StatelessWidget {
  const AppDropdown({
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    super.key,
    this.hint = 'Select',
  });

  final String label;
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final current = items.contains(value) ? value : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.caption.copyWith(color: AppPalette.textSecondary)),
        SizedBox(height: AppSpacing.xxs.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
          decoration: BoxDecoration(
            color: AppPalette.surfaceHighest.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: current,
              isExpanded: true,
              hint: Text(hint, style: AppTextStyles.bodyMedium),
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20.r,
                color: AppPalette.textSecondary,
              ),
              borderRadius: BorderRadius.circular(AppRadius.md.r),
              style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textPrimary),
              items: [for (final item in items) DropdownMenuItem(value: item, child: Text(item))],
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
