import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';

/// Tilted lavender square behind a white square holding a shield icon.
class ReportSuccessBadge extends StatelessWidget {
  const ReportSuccessBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final size = 140.r;
    return SizedBox(
      width: size + 24.r,
      height: size + 24.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: 12 * math.pi / 180,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: AppPalette.primaryLighter,
                borderRadius: BorderRadius.circular(AppRadius.card.r),
              ),
            ),
          ),
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppPalette.surface.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(AppRadius.card.r),
              boxShadow: const [
                BoxShadow(color: AppPalette.cardShadow, blurRadius: 30, offset: Offset(0, 12)),
              ],
            ),
            alignment: Alignment.center,
            child: Container(
              width: 72.r,
              height: 72.r,
              decoration: const BoxDecoration(
                gradient: AppPalette.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.verified_user_rounded, size: 36.r, color: AppPalette.onPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
