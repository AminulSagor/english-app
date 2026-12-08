import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/number_formatter.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/stacked_avatars.dart';

/// White room card with language tag, LIVE badge, people count,
/// stacked avatars and a "Join Room" button.
class LiveRoomCard extends StatelessWidget {
  const LiveRoomCard({required this.room, required this.onJoin, super.key});

  final RoomModel room;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
        border: room.isPopular
            ? Border.all(color: AppPalette.primaryMid.withValues(alpha: 0.1), width: 2)
            : null,
        boxShadow: const [
          BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 8), blurRadius: 30),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _RoomInfo(room: room)),
              SizedBox(width: AppSpacing.sm.w),
              _CountBadge(count: room.participantCount, isPopular: room.isPopular),
            ],
          ),
          SizedBox(height: AppSpacing.lg.h),
          Row(
            children: [
              Expanded(
                child: StackedAvatars(
                  images: room.participantAvatars,
                  totalCount: room.participantCount,
                ),
              ),
              CustomButton(
                label: 'Join Room',
                onPressed: onJoin,
                size: CustomButtonSize.medium,
                expand: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoomInfo extends StatelessWidget {
  const _RoomInfo({required this.room});

  final RoomModel room;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppPalette.glow,
                borderRadius: BorderRadius.circular(AppRadius.xs.r),
              ),
              child: Text(
                room.language.toUpperCase(),
                style: AppTextStyles.caption.copyWith(
                  color: AppPalette.tagTextDark,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            if (room.isLive) ...[
              SizedBox(width: AppSpacing.xs.w),
              const AppSvgIcon(AppIcons.liveDot, width: 7, height: 7),
              SizedBox(width: AppSpacing.xxs.w),
              Text('LIVE', style: AppTextStyles.caption.copyWith(color: AppPalette.live)),
            ],
          ],
        ),
        SizedBox(height: 7.h),
        Text(
          room.title,
          style: AppTextStyles.titleButton.copyWith(height: 22.5 / 18),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.isPopular});

  final int count;
  final bool isPopular;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isPopular)
          Container(
            margin: EdgeInsets.only(bottom: AppSpacing.xxs.h),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: AppPalette.live,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              'POPULAR',
              style: AppTextStyles.caption.copyWith(
                color: AppPalette.onLive,
                fontSize: 8.sp,
                height: 1.5,
              ),
            ),
          ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: AppPalette.surfaceContainer,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppSvgIcon(AppIcons.people, width: 12.8, height: 9.3),
              SizedBox(width: AppSpacing.xxs.w),
              Text(
                NumberFormatter.compact(count),
                style: AppTextStyles.labelSmall.copyWith(color: AppPalette.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
