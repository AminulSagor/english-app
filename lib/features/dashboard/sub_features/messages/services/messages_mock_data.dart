import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/conversation_model.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/inbox_model.dart';

/// Dummy inbox used while `USE_MOCK_DATA=true`.
abstract final class MessagesMockData {
  static final safa = MemberModel(
    id: 'u_safa',
    name: 'Safa',
    avatar: MockImages.activeUsers[0],
    isOnline: true,
  );
  static const arif = MemberModel(
    id: 'u_arif',
    name: 'Arif',
    avatar: MockImages.arif,
    isOnline: true,
  );
  static final meher = MemberModel(
    id: 'u_meher',
    name: 'Meher',
    avatar: MockImages.activeUsers[3],
    isOnline: true,
  );
  static final zayan = MemberModel(
    id: 'u_zayan',
    name: 'Zayan',
    avatar: MockImages.avatars[4],
    isOnline: true,
  );
  static final bulbuli = MemberModel(
    id: 'u_bulbuli',
    name: 'Bulbuli',
    avatar: MockImages.activeUsers[1],
  );
  static final dilkhus = MemberModel(
    id: 'u_dilkhus',
    name: 'Dilkhus',
    avatar: MockImages.activeUsers[4],
  );

  static InboxModel inbox(DateTime now) => InboxModel(
    activeContacts: [safa, arif, meher, zayan],
    conversations: [
      ConversationModel(
        peer: safa,
        lastMessage: 'Bhai, message dekhen ekbar please!',
        lastMessageAt: now.subtract(const Duration(minutes: 2)),
        unreadCount: 2,
      ),
      ConversationModel(
        peer: arif,
        lastMessage: 'Great session today! Learning Bangla with you is fun.',
        lastMessageAt: now.subtract(const Duration(minutes: 8)),
      ),
      for (final peer in [meher, bulbuli, dilkhus])
        ConversationModel(
          peer: peer,
          lastMessage: 'Shubho shokal! How are you?',
          lastMessageAt: now.subtract(const Duration(days: 1)),
        ),
    ],
  );
}
