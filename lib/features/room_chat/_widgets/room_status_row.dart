import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// "# #MOVIE" topic chip and the red "LIVE" badge.
class RoomStatusRow extends StatelessWidget {
  const RoomStatusRow({required this.topic, required this.isLive, super.key});

  final String topic;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.caption.copyWith(letterSpacing: 1);
    return Row(
      children: [
        if (topic.isNotEmpty)
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppPalette.surface,
              borderRadius: BorderRadius.circular(AppRadius.full),
              border: Border.all(color: AppPalette.border),
            ),
            child: Text(
              '#  #${topic.toUpperCase()}',
              style: label.copyWith(color: AppPalette.primaryMid),
            ),
          ),
        const Spacer(),
        if (isLive)
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppPalette.live,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 5.r,
                  height: 5.r,
                  decoration: const BoxDecoration(
                    color: AppPalette.surface,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: AppSpacing.xxs.w),
                Text('LIVE', style: label.copyWith(color: AppPalette.surface)),
              ],
            ),
          ),
      ],
    );
  }
}
