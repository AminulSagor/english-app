import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/conversation_model.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/inbox_model.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/services/messages_service.dart';

/// Messages tab: who is online and recent one-to-one chats.
class MessagesController extends GetxController {
  MessagesController(this._service);

  final MessagesService _service;

  final isLoading = false.obs;
  final inbox = const InboxModel().obs;
  final query = ''.obs;

  // Shown in the header until the profile API supplies one.
  final String userAvatar = MockImages.me;

  List<ConversationModel> get visibleConversations {
    final text = query.value.trim().toLowerCase();
    final all = inbox.value.conversations;
    if (text.isEmpty) return all;
    return all.where((item) => item.peer.name.toLowerCase().contains(text)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchInbox();
  }

  Future<void> fetchInbox() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getInbox);
      if (result.isSuccess && result.data != null) inbox.value = result.data!;
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) => query.value = value;

  void openConversation(ConversationModel conversation) {
    inbox.value = inbox.value.copyWith(
      conversations: [
        for (final item in inbox.value.conversations)
          item.peer.id == conversation.peer.id ? item.copyWith(unreadCount: 0) : item,
      ],
    );
    openChatWith(conversation.peer);
  }

  void openChatWith(MemberModel peer) => Get.toNamed<void>(AppRoutes.directChat, arguments: peer);

  void openNotifications() => Get.toNamed<void>(AppRoutes.notifications);

  void openProfile() => Get.toNamed<void>(AppRoutes.profile);
}
