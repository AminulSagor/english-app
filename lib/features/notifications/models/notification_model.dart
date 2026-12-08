/// Kinds of notification, each with its own card style.
enum NotificationType {
  roomInvite,
  directMessage,
  requestApproved,
  communityUpdate,
  tip;

  static NotificationType fromJson(String? value) => switch (value) {
    'room_invite' => roomInvite,
    'direct_message' => directMessage,
    'request_approved' => requestApproved,
    'community_update' => communityUpdate,
    _ => tip,
  };

  String toJson() => switch (this) {
    roomInvite => 'room_invite',
    directMessage => 'direct_message',
    requestApproved => 'request_approved',
    communityUpdate => 'community_update',
    tip => 'tip',
  };
}

/// One item in the notifications panel.
class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.type,
    required this.createdAt,
    this.actorName,
    this.actorAvatar,
    this.roomId,
    this.roomName,
    this.count,
    this.message,
    this.isRead = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    id: json['id'].toString(),
    type: NotificationType.fromJson(json['type'] as String?),
    createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
    actorName: json['actor_name'] as String?,
    actorAvatar: json['actor_avatar'] as String?,
    roomId: json['room_id']?.toString(),
    roomName: json['room_name'] as String?,
    count: (json['count'] as num?)?.toInt(),
    message: json['message'] as String?,
    isRead: json['is_read'] as bool? ?? false,
  );

  final String id;
  final NotificationType type;
  final DateTime createdAt;

  /// Person who triggered it (invites and messages).
  final String? actorName;
  final String? actorAvatar;
  final String? roomId;
  final String? roomName;

  /// e.g. number of new members for community updates.
  final int? count;

  /// Free text for tips.
  final String? message;
  final bool isRead;

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.toJson(),
    'created_at': createdAt.toIso8601String(),
    'actor_name': actorName,
    'actor_avatar': actorAvatar,
    'room_id': roomId,
    'room_name': roomName,
    'count': count,
    'message': message,
    'is_read': isRead,
  };

  NotificationModel copyWith({
    String? id,
    NotificationType? type,
    DateTime? createdAt,
    String? actorName,
    String? actorAvatar,
    String? roomId,
    String? roomName,
    int? count,
    String? message,
    bool? isRead,
  }) => NotificationModel(
    id: id ?? this.id,
    type: type ?? this.type,
    createdAt: createdAt ?? this.createdAt,
    actorName: actorName ?? this.actorName,
    actorAvatar: actorAvatar ?? this.actorAvatar,
    roomId: roomId ?? this.roomId,
    roomName: roomName ?? this.roomName,
    count: count ?? this.count,
    message: message ?? this.message,
    isRead: isRead ?? this.isRead,
  );
}
