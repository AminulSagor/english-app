import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/features/room_info/models/join_request_model.dart';
import 'package:vanglish/features/room_info/models/room_details_model.dart';

/// Dummy room profile, members and requests matching Figma.
abstract final class RoomInfoMockData {
  static RoomDetailsModel details(DateTime now) => RoomDetailsModel(
    hostName: 'Akatsuki Sen',
    roomCode: '882-941',
    topic: 'Bengali Language Practice & Culture',
    skillLevel: 'Intermediate',
    tags: const ['Language', 'Culture', 'Live'],
    pendingRequests: 12,
    participantCount: 124,
    participants: members(now).take(3).toList(),
    isHost: true,
  );

  static List<MemberModel> members(DateTime now) => [
    MemberModel(
      id: 'u_1',
      name: 'Akatsuki Sen',
      avatar: MockImages.activeUsers[3],
      role: MemberRole.admin,
      isOnline: true,
    ),
    MemberModel(
      id: 'u_2',
      name: 'Priya Mukherjee',
      avatar: MockImages.activeUsers[0],
      isOnline: true,
    ),
    MemberModel(
      id: 'u_3',
      name: 'Rahul Das',
      avatar: MockImages.activeUsers[1],
      role: MemberRole.nativeSpeaker,
      lastSeen: now.subtract(const Duration(minutes: 12)),
    ),
    MemberModel(
      id: 'u_4',
      name: 'Suhana Islam',
      avatar: MockImages.activeUsers[2],
      role: MemberRole.nativeSpeaker,
      isOnline: true,
    ),
    MemberModel(
      id: 'u_5',
      name: 'Tanvir Ahmed',
      avatar: MockImages.avatars[6],
      lastSeen: now.subtract(const Duration(hours: 1)),
    ),
  ];

  static List<JoinRequestModel> requests(DateTime now) => [
    JoinRequestModel(
      id: 'req_1',
      name: 'Fahim Muntassir',
      avatar: MockImages.avatars[0],
      requestedAt: now.subtract(const Duration(hours: 2)),
    ),
    JoinRequestModel(
      id: 'req_2',
      name: 'Tasnia Rahman',
      avatar: MockImages.activeUsers[0],
      requestedAt: now.subtract(const Duration(hours: 5)),
    ),
    JoinRequestModel(
      id: 'req_3',
      name: 'Abrar Hussain',
      avatar: MockImages.avatars[6],
      requestedAt: now.subtract(const Duration(days: 1)),
    ),
  ];
}
