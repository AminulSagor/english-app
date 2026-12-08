import 'package:vanglish/core/models/member_model.dart';

/// Room profile shown on "Room Details".
class RoomDetailsModel {
  const RoomDetailsModel({
    this.hostName = '',
    this.roomCode = '',
    this.topic = '',
    this.skillLevel = '',
    this.tags = const [],
    this.pendingRequests = 0,
    this.participantCount = 0,
    this.participants = const [],
    this.isHost = false,
  });

  factory RoomDetailsModel.fromJson(Map<String, dynamic> json) => RoomDetailsModel(
    hostName: json['host_name'] as String? ?? '',
    roomCode: json['room_code'] as String? ?? '',
    topic: json['topic'] as String? ?? '',
    skillLevel: json['skill_level'] as String? ?? '',
    tags: (json['tags'] as List<dynamic>? ?? []).whereType<String>().toList(),
    pendingRequests: (json['pending_requests'] as num?)?.toInt() ?? 0,
    participantCount: (json['participant_count'] as num?)?.toInt() ?? 0,
    participants: (json['participants'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(MemberModel.fromJson)
        .toList(),
    isHost: json['is_host'] as bool? ?? false,
  );

  final String hostName;

  /// Short public id, e.g. "882-941".
  final String roomCode;
  final String topic;
  final String skillLevel;
  final List<String> tags;
  final int pendingRequests;
  final int participantCount;

  /// First few participants for the preview list.
  final List<MemberModel> participants;

  /// The logged-in user hosts this room (can review requests).
  final bool isHost;

  Map<String, dynamic> toJson() => {
    'host_name': hostName,
    'room_code': roomCode,
    'topic': topic,
    'skill_level': skillLevel,
    'tags': tags,
    'pending_requests': pendingRequests,
    'participant_count': participantCount,
    'participants': participants.map((member) => member.toJson()).toList(),
    'is_host': isHost,
  };

  RoomDetailsModel copyWith({
    String? hostName,
    String? roomCode,
    String? topic,
    String? skillLevel,
    List<String>? tags,
    int? pendingRequests,
    int? participantCount,
    List<MemberModel>? participants,
    bool? isHost,
  }) => RoomDetailsModel(
    hostName: hostName ?? this.hostName,
    roomCode: roomCode ?? this.roomCode,
    topic: topic ?? this.topic,
    skillLevel: skillLevel ?? this.skillLevel,
    tags: tags ?? this.tags,
    pendingRequests: pendingRequests ?? this.pendingRequests,
    participantCount: participantCount ?? this.participantCount,
    participants: participants ?? this.participants,
    isHost: isHost ?? this.isHost,
  );
}
