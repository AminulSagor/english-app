import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';

/// Tilted purple tile with sparkles (Forgot Password hero).
class SparkleBadge extends StatelessWidget {
  const SparkleBadge({super.key});

  static const double _tilt = 12 * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 152.r,
      height: 152.r,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: _tilt,
            child: Container(
              width: 128.r,
              height: 128.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.pill.r),
                gradient: const LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [AppPalette.primaryMid, AppPalette.primaryLight],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppPalette.primaryMid.withValues(alpha: 0.25),
                    offset: const Offset(0, 25),
                    blurRadius: 50,
                    spreadRadius: -12,
                  ),
                ],
              ),
              child: const AppSvgIcon(AppIcons.sparkles, width: 55, height: 55),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GlowBlob(size: 48, color: AppPalette.coral.withValues(alpha: 0.4), blur: 12),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: GlowBlob(
              size: 64,
              color: AppPalette.primaryLighter.withValues(alpha: 0.3),
              blur: 20,
            ),
          ),
        ],
      ),
    );
  }
}
