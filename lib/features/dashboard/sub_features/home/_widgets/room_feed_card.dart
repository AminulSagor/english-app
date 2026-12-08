import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/stacked_avatars.dart';

/// Room in the "All Rooms" feed: tags, title, description, people, Join.
class RoomFeedCard extends StatelessWidget {
  const RoomFeedCard({required this.room, required this.onJoin, super.key});

  final RoomModel room;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.feedShadow, offset: Offset(0, 12), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (room.isLive) ...[
                          const _Tag(label: 'LIVE', color: AppPalette.live, showDot: true),
                          SizedBox(width: AppSpacing.xs.w),
                        ],
                        _Tag(label: room.language.toUpperCase(), color: AppPalette.primaryMid),
                      ],
                    ),
                    SizedBox(height: AppSpacing.xs.h),
                    Text(room.title, style: AppTextStyles.titleLarge),
                    if (room.description.isNotEmpty) ...[
                      SizedBox(height: AppSpacing.xs.h),
                      Text(room.description, style: AppTextStyles.bodyMedium),
                    ],
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm.w),
              StackedAvatars(
                images: room.participantAvatars,
                totalCount: room.participantCount,
                size: 32,
                overlap: 12,
                ringWidth: 2,
              ),
            ],
          ),
          SizedBox(height: 28.h),
          CustomButton(label: 'Join Room', size: CustomButtonSize.medium, onPressed: onJoin),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color, this.showDot = false});

  final String label;
  final Color color;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: AppSpacing.xxs.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 4.r,
              height: 4.r,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            SizedBox(width: AppSpacing.xxs.w),
          ],
          Text(label, style: AppTextStyles.caption.copyWith(color: color, letterSpacing: 1)),
        ],
      ),
    );
  }
}
