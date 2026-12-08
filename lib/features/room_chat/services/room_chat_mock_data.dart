import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/chat_message_model.dart';
import 'package:vanglish/features/room_chat/models/room_chat_model.dart';

/// Dummy chat matching the Figma conversation.
abstract final class RoomChatMockData {
  static RoomChatModel chat(DateTime now) => RoomChatModel(
    topic: 'MOVIE',
    pendingRequests: 5,
    messages: [
      ChatMessageModel(
        id: 'm_1',
        senderName: 'Priyam Das',
        senderAvatar: MockImages.activeUsers[0],
        text: "Can someone explain the difference between 'amitié' and 'amour' in context?",
        sentAt: now.subtract(const Duration(minutes: 9)),
      ),
      ChatMessageModel(
        id: 'm_2',
        senderName: 'Me',
        senderAvatar: MockImages.me,
        text: "It depends on the intensity! 'Amitié' is friendship, while 'Amour' is love.",
        sentAt: now.subtract(const Duration(minutes: 7)),
        isMine: true,
      ),
      ChatMessageModel(
        id: 'm_3',
        senderName: 'Sonia Khan',
        senderAvatar: MockImages.activeUsers[2],
        text: "Also 'Petit ami' means boyfriend, so that's another layer!",
        sentAt: now.subtract(const Duration(minutes: 5)),
      ),
      ChatMessageModel(
        id: 'm_4',
        senderName: 'Me',
        senderAvatar: MockImages.me,
        text: 'Great point, Sonia! Thanks both.',
        sentAt: now.subtract(const Duration(minutes: 2)),
        isMine: true,
      ),
    ],
  );
}
