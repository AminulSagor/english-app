import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/models/chat_message_model.dart';

/// Floating message box: attach, text, emoji and send; shows the quoted reply.
class ChatComposer extends StatelessWidget {
  const ChatComposer({
    required this.controller,
    required this.focusNode,
    required this.onSend,
    required this.onAttach,
    required this.onEmoji,
    required this.onCancelReply,
    super.key,
    this.replyTo,
    this.isSending = false,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSend;
  final VoidCallback onAttach;
  final VoidCallback onEmoji;
  final VoidCallback onCancelReply;
  final ChatMessageModel? replyTo;
  final bool isSending;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(AppSpacing.md.w, 0, AppSpacing.md.w, AppSpacing.xs.h),
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 8), blurRadius: 24),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (replyTo != null) _ReplyPreview(message: replyTo!, onCancel: onCancelReply),
          Row(
            children: [
              _RoundButton(
                icon: Icons.add,
                label: 'Attach',
                color: AppPalette.primaryLighter.withValues(alpha: 0.5),
                iconColor: AppPalette.primaryMid,
                onTap: onAttach,
              ),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => onSend(),
                  style: AppTextStyles.bodyLarge,
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textHint),
                    filled: false,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                onPressed: onEmoji,
                tooltip: 'Emoji',
                icon: Icon(
                  Icons.sentiment_satisfied_alt_outlined,
                  color: AppPalette.textSecondary,
                  size: 22.r,
                ),
              ),
              _RoundButton(
                icon: Icons.send_rounded,
                label: 'Send',
                gradient: AppPalette.primaryDiagonalGradient,
                iconColor: AppPalette.surface,
                onTap: isSending ? null : onSend,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReplyPreview extends StatelessWidget {
  const _ReplyPreview({required this.message, required this.onCancel});

  final ChatMessageModel message;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(AppSpacing.sm.w, AppSpacing.xxs.h, 0, AppSpacing.xxs.h),
      child: Row(
        children: [
          Icon(Icons.reply, size: 16.r, color: AppPalette.primaryMid),
          SizedBox(width: AppSpacing.xs.w),
          Expanded(
            child: Text(
              'Replying to ${message.senderName}: ${message.text}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySmall.copyWith(color: AppPalette.primaryMid),
            ),
          ),
          IconButton(
            onPressed: onCancel,
            tooltip: 'Cancel reply',
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.close, size: 16.r, color: AppPalette.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.onTap,
    this.color,
    this.gradient,
  });

  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback? onTap;
  final Color? color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Container(
        width: 44.r,
        height: 44.r,
        decoration: BoxDecoration(color: color, gradient: gradient, shape: BoxShape.circle),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: Icon(icon, size: 20.r, color: iconColor),
          ),
        ),
      ),
    );
  }
}
