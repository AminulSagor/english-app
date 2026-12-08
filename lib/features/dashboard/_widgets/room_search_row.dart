import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// "Search rooms..." field and the round "+" create-room button.
class RoomSearchRow extends StatelessWidget {
  const RoomSearchRow({
    required this.controller,
    required this.onChanged,
    required this.onCreateRoom,
    super.key,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onCreateRoom;

  @override
  Widget build(BuildContext context) {
    final size = 64.r;
    final radius = BorderRadius.circular(AppRadius.pill.r);
    return Row(
      children: [
        Expanded(
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow: const [
                BoxShadow(color: AppPalette.shadow, offset: Offset(0, 1), blurRadius: 2),
              ],
            ),
            child: SizedBox(
              height: size,
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                style: AppTextStyles.bodyLarge,
                decoration: InputDecoration(
                  hintText: 'Search rooms...',
                  hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textMuted),
                  fillColor: AppPalette.surface,
                  contentPadding: EdgeInsets.symmetric(vertical: 22.h),
                  prefixIcon: const Padding(
                    padding: EdgeInsetsDirectional.only(start: 20, end: 18),
                    child: AppSvgIcon(AppIcons.search, width: 18, height: 18),
                  ),
                  prefixIconConstraints: BoxConstraints(minWidth: 56.w),
                  border: OutlineInputBorder(borderRadius: radius, borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: radius,
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: radius,
                    borderSide: const BorderSide(color: AppPalette.primaryLighter),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.md.w),
        Semantics(
          button: true,
          label: 'Create room',
          child: Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppPalette.primaryDiagonalGradient,
              boxShadow: [
                BoxShadow(
                  color: AppPalette.primaryShadow,
                  offset: Offset(0, 10),
                  blurRadius: 15,
                  spreadRadius: -3,
                ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onCreateRoom,
                customBorder: const CircleBorder(),
                child: const Center(child: AppSvgIcon(AppIcons.addCircle, width: 25, height: 25)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
