import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// 96px soft violet circle holding an icon (OTP and new-password screens).
class IconHalo extends StatelessWidget {
  const IconHalo({
    required this.icon,
    required this.iconWidth,
    required this.iconHeight,
    super.key,
  });

  final String icon;
  final double iconWidth;
  final double iconHeight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96.r,
      height: 96.r,
      alignment: Alignment.center,
      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppPalette.glow),
      child: AppSvgIcon(icon, width: iconWidth, height: iconHeight),
    );
  }
}
