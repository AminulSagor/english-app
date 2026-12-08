import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_logo.dart';

/// Tilted purple logo badge with the "Banglish" word below it.
class BrandBadge extends StatelessWidget {
  const BrandBadge({super.key});

  static const double _tilt = -3 * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.rotate(
          angle: _tilt,
          child: Container(
            width: 80.r,
            height: 80.r,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppPalette.primaryDiagonalGradient,
            ),
            child: Transform.rotate(angle: -_tilt, child: const AppLogo(size: 86)),
          ),
        ),
        SizedBox(height: AppSpacing.md.h),
        Text(AppConstants.appName, style: AppTextStyles.displayLarge),
      ],
    );
  }
}
