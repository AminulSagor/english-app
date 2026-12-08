import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/message_options_dialog.dart';
import 'package:vanglish/features/direct_chat/services/direct_chat_service.dart';

/// One-to-one chat (Figma "Room Chat View" under Messages).
class DirectChatController extends GetxController {
  DirectChatController(this._service);

  final DirectChatService _service;

  /// The other person, passed as the route argument.
  late final MemberModel peer;

  final isLoading = false.obs;
  final isSending = false.obs;
  final messages = <ChatMessageModel>[].obs;
  final replyTo = Rxn<ChatMessageModel>();

  final messageController = TextEditingController();
  final scrollController = ScrollController();
  final messageFocus = FocusNode();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    peer = args is MemberModel ? args : const MemberModel(id: 'unknown', name: 'Chat');
    fetchMessages();
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    messageFocus.dispose();
    super.onClose();
  }

  Future<void> fetchMessages() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getMessages(peer));
      if (result.isSuccess) messages.assignAll(result.data ?? []);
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
        () => _service.sendMessage(peer.id, text, replyToId: quoted?.id),
      );
      if (!result.isSuccess || result.data == null) return;
      messages.add(
        result.data!.copyWith(replyToName: quoted?.senderName, replyToText: quoted?.text),
      );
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

  void _closeThen(void Function() action) {
    Get.back<void>();
    action();
  }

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
      roomName: 'your chat with ${peer.name}',
      reportedUserName: message.senderName,
    ),
  );

  void startVoiceCall() => AppSnackbar.info('Calls with ${peer.name} are coming soon.');

  void startVideoCall() => AppSnackbar.info('Video calls with ${peer.name} are coming soon.');

  void onAttach() => AppSnackbar.info('Attachments are coming soon.');

  void onEmoji() => messageFocus.requestFocus();

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);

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
