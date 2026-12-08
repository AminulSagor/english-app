import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/active_user_model.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/home_feed_model.dart';

/// Dummy home feed matching the Figma content.
abstract final class HomeMockData {
  static final HomeFeedModel feed = HomeFeedModel(
    userAvatar: MockImages.me,
    activeUsers: [
      for (final (i, name) in const ['Sofia', 'Rahat', 'Lia', 'Arjun', 'Nila'].indexed)
        ActiveUserModel(id: 'u_$i', name: name, avatar: MockImages.activeUsers[i]),
    ],
    recentRooms: [
      for (final (i, title) in const [
        'Global Art',
        'Festivals',
        'Pop Music',
        'Exam Prep',
        'Cinema',
      ].indexed)
        RoomModel(
          id: 'recent_$i',
          title: title,
          language: 'English',
          participantCount: 0,
          coverImage: MockImages.rooms[i],
        ),
    ],
    rooms: [
      RoomModel(
        id: 'room_1',
        title: "Akatsuki's World",
        description: 'Daily chat about anime and language nuances.',
        language: 'Bengali',
        participantCount: 14,
        participantAvatars: MockImages.avatars.sublist(0, 2),
      ),
      RoomModel(
        id: 'room_2',
        title: 'Business Idioms Masterclass',
        description: 'Sharpen your workplace English with real examples.',
        language: 'English',
        participantCount: 158,
        participantAvatars: MockImages.avatars.sublist(2, 4),
      ),
      RoomModel(
        id: 'room_3',
        title: 'Spoken Arabic Basics',
        description: 'Everyday phrases for travel and family visits.',
        language: 'Arabic',
        participantCount: 42,
        participantAvatars: MockImages.avatars.sublist(4, 6),
      ),
      RoomModel(
        id: 'room_4',
        title: 'Bollywood & Chill',
        description: 'Learn Hindi through movie dialogues.',
        language: 'Hindi',
        participantCount: 27,
        participantAvatars: MockImages.avatars.sublist(6, 8),
      ),
      RoomModel(
        id: 'room_5',
        title: 'Viajeros',
        description: 'Conversational Spanish for your next trip.',
        language: 'Spanish',
        participantCount: 19,
        participantAvatars: MockImages.avatars.sublist(1, 3),
      ),
    ],
  );
}
