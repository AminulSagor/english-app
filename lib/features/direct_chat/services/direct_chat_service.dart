import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/direct_chat/services/direct_chat_mock_data.dart';

/// One-to-one messages with another learner.
class DirectChatService {
  DirectChatService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<List<ChatMessageModel>> getMessages(MemberModel peer) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return DirectChatMockData.messages(peer, DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.conversationMessages(peer.id));
    return (json as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(ChatMessageModel.fromJson)
        .toList();
  }

  Future<ChatMessageModel> sendMessage(String peerId, String text, {String? replyToId}) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return ChatMessageModel(
        id: 'local_${DateTime.now().millisecondsSinceEpoch}',
        senderName: 'Me',
        senderAvatar: MockImages.me,
        text: text,
        sentAt: DateTime.now(),
        isMine: true,
      );
    }
    final json = await _api.post(
      ApiEndpoints.conversationMessages(peerId),
      data: {'text': text, 'reply_to_id': ?replyToId},
    );
    return ChatMessageModel.fromJson(json as Map<String, dynamic>);
  }
}
