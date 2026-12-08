/// Role badge shown next to a person in rooms and calls.
enum MemberRole {
  admin('ADMIN'),
  speaker('SPEAKER'),
  nativeSpeaker('NATIVE SPEAKER'),
  member('MEMBER');

  const MemberRole(this.label);

  final String label;

  static MemberRole fromJson(String? value) => switch (value) {
    'admin' => admin,
    'speaker' => speaker,
    'native_speaker' => nativeSpeaker,
    _ => member,
  };

  String toJson() => switch (this) {
    admin => 'admin',
    speaker => 'speaker',
    nativeSpeaker => 'native_speaker',
    member => 'member',
  };
}

/// A person inside a room or call.
class MemberModel {
  const MemberModel({
    required this.id,
    required this.name,
    this.avatar,
    this.role = MemberRole.member,
    this.isOnline = false,
    this.lastSeen,
    this.isMuted = false,
    this.isSpeaking = false,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) => MemberModel(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    avatar: json['avatar'] as String?,
    role: MemberRole.fromJson(json['role'] as String?),
    isOnline: json['is_online'] as bool? ?? false,
    lastSeen: DateTime.tryParse(json['last_seen'] as String? ?? ''),
    isMuted: json['is_muted'] as bool? ?? false,
    isSpeaking: json['is_speaking'] as bool? ?? false,
  );

  final String id;
  final String name;

  /// Image URL (or asset path in dummy data).
  final String? avatar;
  final MemberRole role;
  final bool isOnline;
  final DateTime? lastSeen;

  /// Microphone state in calls.
  final bool isMuted;

  /// Currently talking in a call.
  final bool isSpeaking;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'avatar': avatar,
    'role': role.toJson(),
    'is_online': isOnline,
    'last_seen': lastSeen?.toIso8601String(),
    'is_muted': isMuted,
    'is_speaking': isSpeaking,
  };

  MemberModel copyWith({
    String? id,
    String? name,
    String? avatar,
    MemberRole? role,
    bool? isOnline,
    DateTime? lastSeen,
    bool? isMuted,
    bool? isSpeaking,
  }) => MemberModel(
    id: id ?? this.id,
    name: name ?? this.name,
    avatar: avatar ?? this.avatar,
    role: role ?? this.role,
    isOnline: isOnline ?? this.isOnline,
    lastSeen: lastSeen ?? this.lastSeen,
    isMuted: isMuted ?? this.isMuted,
    isSpeaking: isSpeaking ?? this.isSpeaking,
  );
}
