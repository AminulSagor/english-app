import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';

/// Back, room name with a live participant count, and an info button.
class CallHeader extends StatelessWidget {
  const CallHeader({
    required this.title,
    required this.participantCount,
    required this.capacity,
    required this.onInfo,
    super.key,
  });

  final String title;
  final int participantCount;
  final int capacity;
  final VoidCallback onInfo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(AppSpacing.xs.w, AppSpacing.xs.h, AppSpacing.sm.w, 0),
      child: Row(
        children: [
          const AppBackButton(),
          SizedBox(width: AppSpacing.xxs.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleLarge.copyWith(color: AppPalette.primaryDeep),
                ),
                Row(
                  children: [
                    Container(
                      width: 8.r,
                      height: 8.r,
                      decoration: const BoxDecoration(
                        color: AppPalette.live,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppSpacing.xs.w),
                    Text(
                      '$participantCount/$capacity participants',
                      style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onInfo,
            tooltip: 'Call options',
            icon: Icon(Icons.info_outline_rounded, size: 24.r, color: AppPalette.primaryMid),
          ),
        ],
      ),
    );
  }
}
