/// One message in a room chat.
class ChatMessageModel {
  const ChatMessageModel({
    required this.id,
    required this.senderName,
    required this.text,
    required this.sentAt,
    this.senderAvatar,
    this.isMine = false,
    this.replyToName,
    this.replyToText,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) => ChatMessageModel(
    id: json['id'].toString(),
    senderName: json['sender_name'] as String? ?? '',
    text: json['text'] as String? ?? '',
    sentAt: DateTime.tryParse(json['sent_at'] as String? ?? '') ?? DateTime.now(),
    senderAvatar: json['sender_avatar'] as String?,
    isMine: json['is_mine'] as bool? ?? false,
    replyToName: json['reply_to_name'] as String?,
    replyToText: json['reply_to_text'] as String?,
  );

  final String id;
  final String senderName;
  final String text;
  final DateTime sentAt;
  final String? senderAvatar;

  /// Sent by the logged-in user.
  final bool isMine;

  /// Quoted message, when this is a reply.
  final String? replyToName;
  final String? replyToText;

  Map<String, dynamic> toJson() => {
    'id': id,
    'sender_name': senderName,
    'text': text,
    'sent_at': sentAt.toIso8601String(),
    'sender_avatar': senderAvatar,
    'is_mine': isMine,
    'reply_to_name': replyToName,
    'reply_to_text': replyToText,
  };

  ChatMessageModel copyWith({
    String? id,
    String? senderName,
    String? text,
    DateTime? sentAt,
    String? senderAvatar,
    bool? isMine,
    String? replyToName,
    String? replyToText,
  }) => ChatMessageModel(
    id: id ?? this.id,
    senderName: senderName ?? this.senderName,
    text: text ?? this.text,
    sentAt: sentAt ?? this.sentAt,
    senderAvatar: senderAvatar ?? this.senderAvatar,
    isMine: isMine ?? this.isMine,
    replyToName: replyToName ?? this.replyToName,
    replyToText: replyToText ?? this.replyToText,
  );
}
