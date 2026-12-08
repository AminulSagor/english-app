import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Soft blurred circle used as a background accent on many screens.
/// Place inside a Stack with Positioned.
class GlowBlob extends StatelessWidget {
  const GlowBlob({
    required this.size,
    required this.color,
    super.key,
    this.blur = 50,
    this.gradient,
  });

  /// Diameter in design units.
  final double size;
  final Color color;

  /// Blur radius in design units (CSS blur value).
  final double blur;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final sigma = blur / 2;
    return IgnorePointer(
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: Container(
          width: size.r,
          height: size.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: gradient == null ? color : null,
            gradient: gradient,
          ),
        ),
      ),
    );
  }
}
