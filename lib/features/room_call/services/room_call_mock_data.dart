import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/features/room_call/models/room_call_model.dart';

/// Dummy call used while `USE_MOCK_DATA=true`.
abstract final class RoomCallMockData {
  static RoomCallModel call() => RoomCallModel(
    totalParticipants: 34,
    mainSpeakerId: 'u_sarah',
    latestMessageSender: 'Nabila',
    latestMessageText: 'Great session today!',
    participants: [
      const MemberModel(
        id: 'u_sarah',
        name: 'Sarah Chowdhury',
        avatar: MockImages.sarah,
        role: MemberRole.admin,
        isOnline: true,
        isSpeaking: true,
      ),
      const MemberModel(
        id: 'u_zubair',
        name: 'Zubair',
        avatar: MockImages.arif,
        role: MemberRole.speaker,
        isOnline: true,
      ),
      MemberModel(
        id: 'u_nabila',
        name: 'Nabila',
        avatar: MockImages.activeUsers[1],
        role: MemberRole.speaker,
        isOnline: true,
        isMuted: true,
      ),
      MemberModel(
        id: 'u_tanvir',
        name: 'Tanvir',
        avatar: MockImages.activeUsers[2],
        role: MemberRole.speaker,
        isOnline: true,
        isMuted: true,
      ),
      MemberModel(
        id: 'u_akatsuki',
        name: 'Akatsuki Sen',
        avatar: MockImages.avatars[0],
        role: MemberRole.admin,
        isOnline: true,
      ),
      MemberModel(
        id: 'u_riya',
        name: 'Riya Sen',
        avatar: MockImages.activeUsers[3],
        role: MemberRole.speaker,
        isOnline: true,
        isSpeaking: true,
      ),
      MemberModel(
        id: 'u_imran',
        name: 'Imran Kabir',
        avatar: MockImages.activeUsers[4],
        role: MemberRole.speaker,
        isOnline: true,
        isMuted: true,
      ),
    ],
  );
}
