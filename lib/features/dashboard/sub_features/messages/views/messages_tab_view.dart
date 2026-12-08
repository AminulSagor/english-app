import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/features/dashboard/_widgets/home_header.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/_widgets/active_contacts_strip.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/_widgets/conversation_tile.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/controllers/messages_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/conversation_model.dart';

/// Figma "Message".
class MessagesTabView extends GetView<MessagesController> {
  const MessagesTabView({super.key});

  static final List<MemberModel> _skeletonContacts = List.generate(
    4,
    (i) => MemberModel(id: 'skeleton_$i', name: 'Name'),
  );

  static final List<ConversationModel> _skeletonChats = List.generate(
    4,
    (i) => ConversationModel(
      peer: MemberModel(id: 'skeleton_$i', name: 'Contact name'),
      lastMessage: 'Last message preview text',
      lastMessageAt: DateTime(2026),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final horizontal = EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w);
    return RefreshIndicator(
      onRefresh: controller.fetchInbox,
      child: Obx(() {
        final isLoading = controller.isLoading.value;
        final contacts = isLoading ? _skeletonContacts : controller.inbox.value.activeContacts;
        final chats = isLoading ? _skeletonChats : controller.visibleConversations;
        return ListView(
          padding: EdgeInsets.only(bottom: 120.h),
          children: [
            HomeHeader(
              avatar: controller.userAvatar,
              onNotifications: controller.openNotifications,
              onProfile: controller.openProfile,
            ),
            SizedBox(height: AppSpacing.lg.h),
            Skeletonizer(
              enabled: isLoading,
              child: ActiveContactsStrip(contacts: contacts, onTap: controller.openChatWith),
            ),
            SizedBox(height: AppSpacing.md.h),
            Padding(
              padding: horizontal,
              child: AppSearchField(
                hint: 'Search for contacts...',
                fillColor: AppPalette.surfaceHighest,
                onChanged: controller.onSearchChanged,
              ),
            ),
            SizedBox(height: AppSpacing.lg.h),
            Padding(
              padding: horizontal,
              child: Text('RECENT CHATS', style: AppTextStyles.labelCaps),
            ),
            SizedBox(height: AppSpacing.sm.h),
            if (!isLoading && chats.isEmpty)
              Padding(
                padding: EdgeInsets.only(top: AppSpacing.xl.h),
                child: Text(
                  'No conversations yet.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            Skeletonizer(
              enabled: isLoading,
              child: Padding(
                padding: horizontal,
                child: Column(
                  children: [
                    for (final chat in chats)
                      Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
                        child: ConversationTile(
                          conversation: chat,
                          onTap: () => controller.openConversation(chat),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
