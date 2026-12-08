import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/chat_composer.dart';
import 'package:vanglish/core/widgets/message_bubble.dart';
import 'package:vanglish/features/direct_chat/_widgets/direct_chat_header.dart';
import 'package:vanglish/features/direct_chat/controllers/direct_chat_controller.dart';

/// One-to-one chat screen.
class DirectChatView extends GetView<DirectChatController> {
  const DirectChatView({super.key});

  static final List<ChatMessageModel> _skeleton = List.generate(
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
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        current: AppNavTab.message,
        onSelected: controller.onNavSelected,
      ),
      body: Column(
        children: [
          DirectChatHeader(
            peer: controller.peer,
            onCall: controller.startVoiceCall,
            onVideo: controller.startVideoCall,
          ),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final messages = isLoading ? _skeleton : controller.messages;
              return Skeletonizer(
                enabled: isLoading,
                child: ListView.separated(
                  controller: controller.scrollController,
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.md.w,
                    AppSpacing.lg.h,
                    AppSpacing.md.w,
                    AppSpacing.md.h,
                  ),
                  itemCount: messages.length,
                  separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md.h),
                  itemBuilder: (_, index) => MessageBubble(
                    message: messages[index],
                    onLongPress: () => controller.showMessageOptions(messages[index]),
                  ),
                ),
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
