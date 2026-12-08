import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/models/chat_message_model.dart';

/// Chat bubble: white on the left for others, purple on the right for "Me".
class MessageBubble extends StatelessWidget {
  const MessageBubble({required this.message, required this.onLongPress, super.key});

  final ChatMessageModel message;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final radius = Radius.circular(AppRadius.lg.r);
    final textColor = mine ? AppPalette.surface : AppPalette.textPrimary;

    final bubble = GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: mine ? AppPalette.primaryMid : AppPalette.surface,
          borderRadius: BorderRadius.only(
            topLeft: radius,
            topRight: radius,
            bottomLeft: mine ? radius : Radius.circular(AppSpacing.xs.r),
            bottomRight: mine ? Radius.circular(AppSpacing.xs.r) : radius,
          ),
          boxShadow: const [
            BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 6), blurRadius: 16),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.replyToText != null) ...[
              _Quote(name: message.replyToName ?? '', text: message.replyToText!, mine: mine),
              SizedBox(height: AppSpacing.xs.h),
            ],
            Text(
              message.text,
              style: AppTextStyles.bodyMedium.copyWith(color: textColor, height: 1.55),
            ),
          ],
        ),
      ),
    );

    final avatar = AppAvatar(image: message.senderAvatar, size: 34);

    return Column(
      crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 52.w),
          child: Text(
            mine ? 'Me' : message.senderName,
            style: AppTextStyles.caption.copyWith(
              color: mine ? AppPalette.primaryMid : AppPalette.textSecondary,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.xxs.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: mine ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (!mine) ...[avatar, SizedBox(width: AppSpacing.xs.w)],
            Flexible(child: bubble),
            if (mine) ...[SizedBox(width: AppSpacing.xs.w), avatar],
          ],
        ),
      ],
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote({required this.name, required this.text, required this.mine});

  final String name;
  final String text;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final color = mine ? AppPalette.surface : AppPalette.primaryMid;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm.r),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Text(
        '$name: $text',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.bodySmall.copyWith(color: color),
      ),
    );
  }
}
