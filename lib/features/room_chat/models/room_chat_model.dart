import 'package:vanglish/core/models/chat_message_model.dart';

/// Chat screen data: topic, join requests waiting, and recent messages.
class RoomChatModel {
  const RoomChatModel({this.topic = '', this.pendingRequests = 0, this.messages = const []});

  factory RoomChatModel.fromJson(Map<String, dynamic> json) => RoomChatModel(
    topic: json['topic'] as String? ?? '',
    pendingRequests: (json['pending_requests'] as num?)?.toInt() ?? 0,
    messages: (json['messages'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(ChatMessageModel.fromJson)
        .toList(),
  );

  /// Hashtag shown under the header, e.g. "MOVIE".
  final String topic;

  /// Join requests the host still has to review (0 hides the banner).
  final int pendingRequests;
  final List<ChatMessageModel> messages;

  Map<String, dynamic> toJson() => {
    'topic': topic,
    'pending_requests': pendingRequests,
    'messages': messages.map((message) => message.toJson()).toList(),
  };

  RoomChatModel copyWith({String? topic, int? pendingRequests, List<ChatMessageModel>? messages}) =>
      RoomChatModel(
        topic: topic ?? this.topic,
        pendingRequests: pendingRequests ?? this.pendingRequests,
        messages: messages ?? this.messages,
      );
}
