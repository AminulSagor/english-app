import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/stacked_avatars.dart';

/// "NEW ROOM" card with the room name and first members.
class CreatedRoomCard extends StatelessWidget {
  const CreatedRoomCard({required this.room, super.key});

  final RoomModel room;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.cardShadow, blurRadius: 40, offset: Offset(0, 16)),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 56.r,
            height: 56.r,
            decoration: BoxDecoration(
              color: AppPalette.violet.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(AppRadius.md.r),
            ),
            child: Icon(Icons.meeting_room_rounded, size: 28.r, color: AppPalette.primaryDeep),
          ),
          SizedBox(height: AppSpacing.md.h),
          Text('NEW ROOM', style: AppTextStyles.labelCaps.copyWith(color: AppPalette.primaryMid)),
          SizedBox(height: AppSpacing.xxs.h),
          Text(room.title, textAlign: TextAlign.center, style: AppTextStyles.headlineMedium),
          if (room.participantAvatars.isNotEmpty) ...[
            SizedBox(height: AppSpacing.md.h),
            StackedAvatars(
              images: room.participantAvatars,
              totalCount: room.participantCount,
              size: 36,
              overlap: 10,
              ringWidth: 2,
            ),
          ],
        ],
      ),
    );
  }
}
