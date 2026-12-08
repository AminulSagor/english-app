import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Room picture with verified badge, name, host and room id.
class RoomProfileHeader extends StatelessWidget {
  const RoomProfileHeader({
    required this.title,
    required this.hostName,
    required this.roomCode,
    super.key,
    this.image,
  });

  final String title;
  final String hostName;
  final String roomCode;
  final String? image;

  @override
  Widget build(BuildContext context) {
    final size = 100.r;
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg.r),
                border: Border.all(color: AppPalette.surface, width: 4),
                boxShadow: const [
                  BoxShadow(color: AppPalette.shadowSoft, offset: Offset(0, 10), blurRadius: 20),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: image == null
                    ? const ColoredBox(color: AppPalette.surfaceHigh)
                    : Image.asset(image!, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              right: -4.r,
              bottom: -4.r,
              child: Container(
                width: 26.r,
                height: 26.r,
                decoration: BoxDecoration(
                  color: AppPalette.primaryMid,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppPalette.surface, width: 2),
                ),
                child: Icon(Icons.verified, size: 14.r, color: AppPalette.surface),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.md.h),
        Text(title, textAlign: TextAlign.center, style: AppTextStyles.headlineStrong),
        SizedBox(height: AppSpacing.xxs.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Host: $hostName', style: AppTextStyles.bodyMedium),
            Text('  •  ', style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textHint)),
            Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppPalette.surfaceHighest,
                borderRadius: BorderRadius.circular(AppRadius.xs.r),
              ),
              child: Text(
                'ID: $roomCode',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppPalette.textPrimary,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
