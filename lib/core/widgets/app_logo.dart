import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';

/// Round Banglish logo, cropped the same way as in Figma
/// (the source image has white padding, so it is zoomed in).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64});

  /// Diameter in design units.
  final double size;

  // Crop values from Figma: image is 155.88% × 163.08% of its frame.
  static const double _zoomX = 1.5588;
  static const double _zoomY = 1.6308;
  static const Alignment _focus = Alignment(0, -0.17);

  @override
  Widget build(BuildContext context) {
    final dimension = size.r;
    return ClipOval(
      child: SizedBox.square(
        dimension: dimension,
        child: OverflowBox(
          maxWidth: dimension * _zoomX,
          maxHeight: dimension * _zoomY,
          alignment: _focus,
          child: Image.asset(
            AppImages.logo,
            width: dimension * _zoomX,
            height: dimension * _zoomY,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
