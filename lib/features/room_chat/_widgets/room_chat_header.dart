import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/app_tag.dart';
import 'package:vanglish/core/widgets/stacked_avatars.dart';

/// Floating room card at the top of the chat: name, language, people, call buttons.
class RoomChatHeader extends StatelessWidget {
  const RoomChatHeader({
    required this.room,
    required this.onInfo,
    required this.onCall,
    required this.onVideo,
    super.key,
  });

  final RoomModel room;
  final VoidCallback onInfo;
  final VoidCallback onCall;
  final VoidCallback onVideo;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(AppSpacing.md.w, AppSpacing.md.h, AppSpacing.md.w, 0),
        child: Row(
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              decoration: const BoxDecoration(
                color: AppPalette.surface,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppPalette.cardShadow, blurRadius: 12)],
              ),
              child: const AppBackButton(),
            ),
            SizedBox(width: AppSpacing.sm.w),
            Expanded(
              child: GestureDetector(
                onTap: onInfo,
                child: Container(
                  padding: EdgeInsets.fromLTRB(AppSpacing.md.w, 10.h, AppSpacing.sm.w, 10.h),
                  decoration: BoxDecoration(
                    color: AppPalette.surface,
                    borderRadius: BorderRadius.circular(AppRadius.card.r),
                    boxShadow: const [
                      BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 8), blurRadius: 24),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          AppAvatar(image: room.coverImage, size: 26),
                          SizedBox(width: AppSpacing.xs.w),
                          Expanded(
                            child: Text(
                              room.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.titleSmall.copyWith(
                                color: AppPalette.primaryMid,
                              ),
                            ),
                          ),
                          AppTag(label: room.language, color: AppPalette.primaryMid),
                          SizedBox(width: AppSpacing.xs.w),
                          Text(
                            '${room.participantCount}/${room.capacity}',
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.xxs.h),
                      Row(
                        children: [
                          StackedAvatars(
                            images: room.participantAvatars,
                            totalCount: room.participantCount,
                            size: 22,
                            overlap: 8,
                            ringWidth: 1.5,
                          ),
                          const Spacer(),
                          _HeaderIcon(
                            icon: Icons.call_outlined,
                            label: 'Voice call',
                            onTap: onCall,
                          ),
                          _HeaderIcon(
                            icon: Icons.videocam_outlined,
                            label: 'Video call',
                            onTap: onVideo,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: label,
      visualDensity: VisualDensity.compact,
      icon: Icon(icon, size: 20.r, color: AppPalette.primaryMid),
    );
  }
}
