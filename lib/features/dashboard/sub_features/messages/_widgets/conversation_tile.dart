import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/date_formatter.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/conversation_model.dart';

/// White pill: avatar, name, last message and time.
class ConversationTile extends StatelessWidget {
  const ConversationTile({required this.conversation, required this.onTap, super.key});

  final ConversationModel conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    final unread = conversation.isUnread;
    return Material(
      color: AppPalette.surface,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.sm.h),
          child: Row(
            children: [
              AppAvatar(image: conversation.peer.avatar, size: 48),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            conversation.peer.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.titleMedium,
                          ),
                        ),
                        Text(
                          unread
                              ? DateFormatter.relative(conversation.lastMessageAt).toUpperCase()
                              : DateFormatter.relative(conversation.lastMessageAt),
                          style: AppTextStyles.caption.copyWith(
                            color: unread ? AppPalette.primaryMid : AppPalette.textHint,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      conversation.lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: unread ? AppPalette.textPrimary : AppPalette.textSecondary,
                        fontWeight: unread ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
