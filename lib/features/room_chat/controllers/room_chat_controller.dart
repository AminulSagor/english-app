import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/message_options_dialog.dart';
import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/features/room_chat/models/room_chat_model.dart';
import 'package:vanglish/features/room_chat/services/room_chat_service.dart';

/// Room chat: loads messages, sends, replies, copies and reports messages.
class RoomChatController extends GetxController {
  RoomChatController(this._service);

  final RoomChatService _service;

  /// Room passed in as the route argument.
  late final RoomModel room;

  final isLoading = false.obs;
  final isSending = false.obs;
  final chat = const RoomChatModel().obs;
  final replyTo = Rxn<ChatMessageModel>();

  final messageController = TextEditingController();
  final scrollController = ScrollController();
  final messageFocus = FocusNode();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'Room', language: '', participantCount: 0);
    fetchChat();
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    messageFocus.dispose();
    super.onClose();
  }

  Future<void> fetchChat() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getChat(room.id));
      if (result.isSuccess && result.data != null) chat.value = result.data!;
    } finally {
      isLoading.value = false;
      _scrollToEnd();
    }
  }

  Future<void> send() async {
    final text = messageController.text.trim();
    if (text.isEmpty || isSending.value) return;
    isSending.value = true;
    final quoted = replyTo.value;
    try {
      final result = await ApiErrorHandler.call(
        () => _service.sendMessage(room.id, text, replyToId: quoted?.id),
      );
      if (!result.isSuccess || result.data == null) return;
      final sent = result.data!.copyWith(
        replyToName: quoted?.senderName,
        replyToText: quoted?.text,
      );
      chat.value = chat.value.copyWith(messages: [...chat.value.messages, sent]);
      messageController.clear();
      replyTo.value = null;
      _scrollToEnd();
    } finally {
      isSending.value = false;
    }
  }

  void showMessageOptions(ChatMessageModel message) => Get.dialog<void>(
    MessageOptionsDialog(
      canReport: !message.isMine,
      onCopy: () => _closeThen(() => copyText(message)),
      onReply: () => _closeThen(() => startReply(message)),
      onReport: () => _closeThen(() => reportMessage(message)),
    ),
  );

  Future<void> copyText(ChatMessageModel message) async {
    await Clipboard.setData(ClipboardData(text: message.text));
    AppSnackbar.info('Message copied.');
  }

  void startReply(ChatMessageModel message) {
    replyTo.value = message;
    messageFocus.requestFocus();
  }

  void cancelReply() => replyTo.value = null;

  void reportMessage(ChatMessageModel message) => Get.toNamed<void>(
    AppRoutes.report,
    arguments: ReportArgsModel(
      target: ReportTarget.message,
      targetId: message.id,
      roomName: room.title,
      reportedUserName: message.senderName,
    ),
  );

  void openRoomInfo() => Get.toNamed<void>(AppRoutes.roomInfo, arguments: room);

  void reviewRequests() => Get.toNamed<void>(AppRoutes.roomPendingMembers, arguments: room);

  void startCall() => Get.toNamed<void>(AppRoutes.roomCall, arguments: room);

  void onAttach() => AppSnackbar.info('Attachments are coming soon.');

  void onEmoji() => AppSnackbar.info('Emoji picker is coming soon.');

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);

  void _closeThen(VoidCallback action) {
    if (Get.isDialogOpen ?? false) Get.back<void>();
    action();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }
}
