import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/widgets/app_tag.dart';

/// Row in the call participant list; purple outline while speaking.
class CallParticipantTile extends StatelessWidget {
  const CallParticipantTile({required this.member, required this.onMenu, super.key});

  final MemberModel member;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final isAdmin = member.role == MemberRole.admin;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.sm.h),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
        border: member.isSpeaking ? Border.all(color: AppPalette.primaryMid, width: 1.5) : null,
      ),
      child: Row(
        children: [
          AppAvatar(
            image: member.avatar,
            size: 44,
            ringColor: member.isSpeaking ? AppPalette.primaryLighter : null,
            ringWidth: member.isSpeaking ? 3 : 0,
          ),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        member.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleSmall,
                      ),
                    ),
                    if (member.isSpeaking) ...[
                      SizedBox(width: AppSpacing.xs.w),
                      Container(
                        width: 8.r,
                        height: 8.r,
                        decoration: const BoxDecoration(
                          color: AppPalette.primaryMid,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: AppSpacing.xxs.h),
                AppTag(
                  label: isAdmin ? MemberRole.admin.label : MemberRole.speaker.label,
                  color: isAdmin ? AppPalette.primaryMid : AppPalette.textSecondary,
                  solid: isAdmin,
                ),
              ],
            ),
          ),
          Icon(
            member.isMuted ? Icons.mic_off_rounded : Icons.mic_rounded,
            size: 20.r,
            color: member.isMuted ? AppPalette.live : AppPalette.primaryMid,
          ),
          IconButton(
            onPressed: onMenu,
            tooltip: 'More options',
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.more_vert, size: 20.r, color: AppPalette.textHint),
          ),
        ],
      ),
    );
  }
}
