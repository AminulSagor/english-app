import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// Pill search box with a magnifier icon.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    required this.hint,
    required this.onChanged,
    super.key,
    this.controller,
    this.fillColor = AppPalette.surface,
    this.height = 56,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;
  final Color fillColor;

  /// Design height.
  final double height;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    final border = OutlineInputBorder(borderRadius: radius, borderSide: BorderSide.none);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: fillColor == AppPalette.surface
            ? const [BoxShadow(color: AppPalette.shadow, offset: Offset(0, 1), blurRadius: 2)]
            : null,
      ),
      child: SizedBox(
        height: height.r,
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          style: AppTextStyles.bodyLarge,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textHint),
            fillColor: fillColor,
            isCollapsed: true,
            contentPadding: EdgeInsets.symmetric(vertical: AppSpacing.md.h),
            prefixIcon: const Padding(
              padding: EdgeInsetsDirectional.only(start: 20, end: 14),
              child: AppSvgIcon(AppIcons.search, width: 18, height: 18),
            ),
            prefixIconConstraints: BoxConstraints(minWidth: 52.w),
            border: border,
            enabledBorder: border,
            focusedBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: const BorderSide(color: AppPalette.primaryLighter),
            ),
          ),
        ),
      ),
    );
  }
}
