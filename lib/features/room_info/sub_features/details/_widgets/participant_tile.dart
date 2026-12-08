import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/date_formatter.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/widgets/app_tag.dart';

/// Rounded participant row with status and a message button.
class ParticipantTile extends StatelessWidget {
  const ParticipantTile({required this.member, required this.onMessage, super.key});

  final MemberModel member;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.sm.w,
        AppSpacing.sm.h,
        AppSpacing.xxs.w,
        AppSpacing.sm.h,
      ),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card.r),
      ),
      child: Row(
        children: [
          AppAvatar(image: member.avatar, size: 40),
          SizedBox(width: AppSpacing.sm.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        member.name,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleSmall,
                      ),
                    ),
                    if (member.role == MemberRole.admin) ...[
                      SizedBox(width: AppSpacing.xs.w),
                      const AppTag(label: 'Admin', color: AppPalette.primaryMid, solid: true),
                    ],
                  ],
                ),
                Text(
                  member.role == MemberRole.nativeSpeaker
                      ? 'Native Speaker'
                      : DateFormatter.presence(
                          isOnline: member.isOnline,
                          lastSeen: member.lastSeen,
                        ),
                  style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onMessage,
            tooltip: 'Message ${member.name}',
            icon: Icon(Icons.chat_bubble, size: 20.r, color: AppPalette.textSecondary),
          ),
        ],
      ),
    );
  }
}
