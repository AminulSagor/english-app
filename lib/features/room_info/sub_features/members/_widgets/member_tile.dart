import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/date_formatter.dart';
import 'package:vanglish/core/widgets/app_tag.dart';
import 'package:vanglish/core/widgets/presence_avatar.dart';

/// Member row: avatar with presence, name, role tag, menu and message button.
class MemberTile extends StatelessWidget {
  const MemberTile({
    required this.member,
    required this.onMenu,
    required this.onMessage,
    super.key,
  });

  final MemberModel member;
  final VoidCallback onMenu;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.md.h),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
      ),
      child: Row(
        children: [
          PresenceAvatar(image: member.avatar, isOnline: member.isOnline),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleMedium,
                ),
                Text(
                  DateFormatter.presence(isOnline: member.isOnline, lastSeen: member.lastSeen),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall,
                ),
                SizedBox(height: AppSpacing.xxs.h),
                AppTag(
                  label: member.role.label,
                  color: member.role == MemberRole.admin
                      ? AppPalette.primaryMid
                      : AppPalette.textSecondary,
                  solid: member.role == MemberRole.admin,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onMenu,
            tooltip: 'More options',
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.more_vert, size: 20.r, color: AppPalette.primaryMid),
          ),
          Material(
            color: AppPalette.surfaceHighest,
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onMessage,
              customBorder: const CircleBorder(),
              child: Padding(
                padding: EdgeInsets.all(10.r),
                child: Icon(Icons.forum_outlined, size: 18.r, color: AppPalette.primaryMid),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
