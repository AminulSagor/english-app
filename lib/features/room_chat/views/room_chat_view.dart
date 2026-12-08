import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/chat_composer.dart';
import 'package:vanglish/core/widgets/message_bubble.dart';
import 'package:vanglish/features/room_chat/_widgets/pending_approval_banner.dart';
import 'package:vanglish/features/room_chat/_widgets/room_chat_header.dart';
import 'package:vanglish/features/room_chat/_widgets/room_status_row.dart';
import 'package:vanglish/features/room_chat/controllers/room_chat_controller.dart';
import 'package:vanglish/core/models/chat_message_model.dart';

/// Room chat (Figma "Room Chat View").
class RoomChatView extends GetView<RoomChatController> {
  const RoomChatView({super.key});

  static final List<ChatMessageModel> _skeletonMessages = List.generate(
    4,
    (i) => ChatMessageModel(
      id: 'skeleton_$i',
      senderName: 'Loading name',
      text: 'Loading message text that spans a line',
      sentAt: DateTime(2026),
      isMine: i.isOdd,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final room = controller.room;
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        current: AppNavTab.myRooms,
        onSelected: controller.onNavSelected,
      ),
      body: Column(
        children: [
          RoomChatHeader(
            room: room,
            onInfo: controller.openRoomInfo,
            onCall: controller.startCall,
            onVideo: controller.startCall,
          ),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final chat = controller.chat.value;
              final messages = isLoading ? _skeletonMessages : chat.messages;

              return ListView(
                controller: controller.scrollController,
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.md.w,
                  AppSpacing.sm.h,
                  AppSpacing.md.w,
                  AppSpacing.md.h,
                ),
                children: [
                  RoomStatusRow(topic: chat.topic, isLive: room.isLive),
                  if (chat.pendingRequests > 0) ...[
                    SizedBox(height: AppSpacing.sm.h),
                    PendingApprovalBanner(
                      count: chat.pendingRequests,
                      onReview: controller.reviewRequests,
                    ),
                  ],
                  SizedBox(height: AppSpacing.md.h),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      children: [
                        for (final message in messages)
                          Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                            child: MessageBubble(
                              message: message,
                              onLongPress: () => controller.showMessageOptions(message),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            }),
          ),
          Obx(
            () => ChatComposer(
              controller: controller.messageController,
              focusNode: controller.messageFocus,
              replyTo: controller.replyTo.value,
              isSending: controller.isSending.value,
              onSend: controller.send,
              onAttach: controller.onAttach,
              onEmoji: controller.onEmoji,
              onCancelReply: controller.cancelReply,
            ),
          ),
        ],
      ),
    );
  }
}
