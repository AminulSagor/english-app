import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/features/room_chat/models/room_chat_model.dart';
import 'package:vanglish/features/room_chat/services/room_chat_mock_data.dart';

/// Loads a room's chat and sends messages.
class RoomChatService {
  RoomChatService(this._api);

  final ApiClient _api;

  Future<RoomChatModel> getChat(String roomId) async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return RoomChatMockData.chat(DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.roomMessages(roomId));
    return RoomChatModel.fromJson(json as Map<String, dynamic>);
  }

  Future<ChatMessageModel> sendMessage(String roomId, String text, {String? replyToId}) async {
    if (EnvConfig.useMockData) {
      return ChatMessageModel(
        id: 'local_${DateTime.now().microsecondsSinceEpoch}',
        senderName: 'Me',
        senderAvatar: MockImages.me,
        text: text,
        sentAt: DateTime.now(),
        isMine: true,
      );
    }
    final json = await _api.post(
      ApiEndpoints.roomMessages(roomId),
      data: {'text': text, 'reply_to_id': ?replyToId},
    );
    return ChatMessageModel.fromJson(json as Map<String, dynamic>);
  }
}
