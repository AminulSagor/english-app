import 'package:vanglish/core/models/member_model.dart';

/// One row in "Recent Chats".
class ConversationModel {
  const ConversationModel({
    required this.peer,
    required this.lastMessage,
    required this.lastMessageAt,
    this.unreadCount = 0,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) => ConversationModel(
    peer: MemberModel.fromJson(json['peer'] as Map<String, dynamic>? ?? const {}),
    lastMessage: json['last_message'] as String? ?? '',
    lastMessageAt: DateTime.tryParse(json['last_message_at'] as String? ?? '') ?? DateTime.now(),
    unreadCount: json['unread_count'] as int? ?? 0,
  );

  /// The other person in the conversation.
  final MemberModel peer;
  final String lastMessage;
  final DateTime lastMessageAt;
  final int unreadCount;

  bool get isUnread => unreadCount > 0;

  Map<String, dynamic> toJson() => {
    'peer': peer.toJson(),
    'last_message': lastMessage,
    'last_message_at': lastMessageAt.toIso8601String(),
    'unread_count': unreadCount,
  };

  ConversationModel copyWith({
    MemberModel? peer,
    String? lastMessage,
    DateTime? lastMessageAt,
    int? unreadCount,
  }) => ConversationModel(
    peer: peer ?? this.peer,
    lastMessage: lastMessage ?? this.lastMessage,
    lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    unreadCount: unreadCount ?? this.unreadCount,
  );
}
