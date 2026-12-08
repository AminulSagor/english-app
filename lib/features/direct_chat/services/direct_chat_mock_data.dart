import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/core/models/member_model.dart';

/// Dummy conversation used while `USE_MOCK_DATA=true`.
abstract final class DirectChatMockData {
  static List<ChatMessageModel> messages(MemberModel peer, DateTime now) => [
    ChatMessageModel(
      id: 'dm_1',
      senderName: peer.name,
      senderAvatar: peer.avatar,
      text: "Can someone explain the difference between 'amitié' and 'amour' in context?",
      sentAt: now.subtract(const Duration(minutes: 12)),
    ),
    ChatMessageModel(
      id: 'dm_2',
      senderName: 'Me',
      senderAvatar: MockImages.me,
      text: "It depends on the intensity! 'Amitié' is friendship, while 'Amour' is love.",
      sentAt: now.subtract(const Duration(minutes: 10)),
      isMine: true,
    ),
    ChatMessageModel(
      id: 'dm_3',
      senderName: peer.name,
      senderAvatar: peer.avatar,
      text: "Also 'Petit ami' means boyfriend, so that's another layer!",
      sentAt: now.subtract(const Duration(minutes: 6)),
    ),
    ChatMessageModel(
      id: 'dm_4',
      senderName: 'Me',
      senderAvatar: MockImages.me,
      text: 'Got it! Thanks a lot.',
      sentAt: now.subtract(const Duration(minutes: 2)),
      isMine: true,
    ),
  ];
}
