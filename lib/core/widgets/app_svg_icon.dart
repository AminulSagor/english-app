import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Shows a bundled SVG icon at a responsive size.
/// Pass [color] only to recolour the icon; otherwise Figma colours are kept.
class AppSvgIcon extends StatelessWidget {
  const AppSvgIcon(this.asset, {super.key, this.width, this.height, this.color});

  final String asset;

  /// Design width in Figma units (scaled with ScreenUtil).
  final double? width;

  /// Design height in Figma units (scaled with ScreenUtil).
  final double? height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: width?.r,
      height: height?.r,
      colorFilter: color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}
