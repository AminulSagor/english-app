import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_tag.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/stacked_avatars.dart';

/// Compact room card in "My Rooms" (status, language, privacy, Join / Waiting).
class MyRoomCard extends StatelessWidget {
  const MyRoomCard({
    required this.room,
    required this.onJoin,
    required this.onOpen,
    super.key,
    this.isJoining = false,
  });

  final RoomModel room;
  final VoidCallback onJoin;
  final VoidCallback onOpen;
  final bool isJoining;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: Container(
        padding: EdgeInsets.fromLTRB(AppSpacing.md.r, AppSpacing.md.r, AppSpacing.md.r, 14.r),
        decoration: BoxDecoration(
          color: AppPalette.surface,
          borderRadius: BorderRadius.circular(AppRadius.card.r),
          boxShadow: const [
            BoxShadow(color: AppPalette.feedShadow, offset: Offset(0, 12), blurRadius: 12),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (room.isLive)
                  const AppTag(label: 'Live', color: AppPalette.live, showDot: true)
                else
                  const AppTag(
                    label: 'Inactive',
                    color: AppPalette.textSecondary,
                    icon: Icons.history_toggle_off,
                  ),
                SizedBox(width: AppSpacing.xs.w),
                AppTag(label: room.language, color: AppTag.languageColor(room.language)),
                const Spacer(),
                AppTag(
                  label: room.isPrivate ? 'Private' : 'Public',
                  color: room.isPrivate ? AppPalette.primaryMid : AppPalette.green,
                  icon: room.isPrivate ? Icons.lock_outline : Icons.public,
                  uppercase: false,
                ),
                SizedBox(width: AppSpacing.xs.w),
                StackedAvatars(
                  images: room.participantAvatars,
                  totalCount: room.participantCount,
                  size: 24,
                  overlap: 8,
                  ringWidth: 2,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xs.h),
            Text(room.title, style: AppTextStyles.titleMedium),
            Text(
              room.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySmall,
            ),
            SizedBox(height: AppSpacing.sm.h),
            if (room.isPendingApproval)
              const _WaitingBadge()
            else
              CustomButton(
                label: 'Join Room',
                size: CustomButtonSize.small,
                isLoading: isJoining,
                onPressed: onJoin,
              ),
          ],
        ),
      ),
    );
  }
}

class _WaitingBadge extends StatelessWidget {
  const _WaitingBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppPalette.primaryLighter.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
      ),
      child: Text(
        'Waiting For Approval',
        style: AppTextStyles.titleSmall.copyWith(color: AppPalette.primaryMid),
      ),
    );
  }
}
