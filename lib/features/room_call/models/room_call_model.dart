import 'package:vanglish/core/models/member_model.dart';

/// Live call state for a room.
class RoomCallModel {
  const RoomCallModel({
    this.participants = const [],
    this.totalParticipants = 0,
    this.mainSpeakerId,
    this.latestMessageSender,
    this.latestMessageText,
  });

  factory RoomCallModel.fromJson(Map<String, dynamic> json) => RoomCallModel(
    participants: (json['participants'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(MemberModel.fromJson)
        .toList(),
    totalParticipants: json['total_participants'] as int? ?? 0,
    mainSpeakerId: json['main_speaker_id']?.toString(),
    latestMessageSender: json['latest_message_sender'] as String?,
    latestMessageText: json['latest_message_text'] as String?,
  );

  /// People sent by the server (may be fewer than [totalParticipants]).
  final List<MemberModel> participants;
  final int totalParticipants;
  final String? mainSpeakerId;
  final String? latestMessageSender;
  final String? latestMessageText;

  MemberModel? get mainSpeaker {
    for (final member in participants) {
      if (member.id == mainSpeakerId) return member;
    }
    return participants.isEmpty ? null : participants.first;
  }

  /// Everyone except the main speaker.
  List<MemberModel> get others =>
      participants.where((member) => member.id != mainSpeaker?.id).toList();

  Map<String, dynamic> toJson() => {
    'participants': participants.map((member) => member.toJson()).toList(),
    'total_participants': totalParticipants,
    'main_speaker_id': mainSpeakerId,
    'latest_message_sender': latestMessageSender,
    'latest_message_text': latestMessageText,
  };

  RoomCallModel copyWith({
    List<MemberModel>? participants,
    int? totalParticipants,
    String? mainSpeakerId,
    String? latestMessageSender,
    String? latestMessageText,
  }) => RoomCallModel(
    participants: participants ?? this.participants,
    totalParticipants: totalParticipants ?? this.totalParticipants,
    mainSpeakerId: mainSpeakerId ?? this.mainSpeakerId,
    latestMessageSender: latestMessageSender ?? this.latestMessageSender,
    latestMessageText: latestMessageText ?? this.latestMessageText,
  );
}
