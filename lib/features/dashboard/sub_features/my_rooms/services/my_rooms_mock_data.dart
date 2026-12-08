import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';

/// Dummy "My Rooms" content matching Figma.
abstract final class MyRoomsMockData {
  static final List<RoomModel> rooms = [
    RoomModel(
      id: 'room_1',
      title: "Akatsuki's World",
      description: 'Daily chat about anime and language nuances.',
      language: 'Bengali',
      participantCount: 34,
      participantAvatars: MockImages.avatars.sublist(0, 2),
      coverImage: MockImages.avatars[2],
    ),
    RoomModel(
      id: 'room_6',
      title: 'Tech Talk Fridays',
      description: 'Latest in AI and Silicon Valley news, in simple English.',
      language: 'English',
      participantCount: 46,
      participantAvatars: MockImages.avatars.sublist(3, 4),
      isLive: false,
      isPrivate: true,
      isPendingApproval: true,
    ),
    RoomModel(
      id: 'room_7',
      title: 'Poetry & Tea',
      description: 'Relaxing evening of classic Arabic poetry readings.',
      language: 'Arabic',
      participantCount: 9,
      participantAvatars: MockImages.avatars.sublist(5, 6),
    ),
  ];

  static final List<RoomModel> recentRooms = [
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
  ];
}
