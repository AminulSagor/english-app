/// A practice room, shown in room lists across the app.
class RoomModel {
  const RoomModel({
    required this.id,
    required this.title,
    required this.language,
    required this.participantCount,
    this.description = '',
    this.coverImage,
    this.participantAvatars = const [],
    this.capacity = 50,
    this.isLive = true,
    this.isPopular = false,
    this.isPrivate = false,
    this.isPendingApproval = false,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) => RoomModel(
    id: json['id'].toString(),
    title: json['title'] as String? ?? '',
    language: json['language'] as String? ?? '',
    participantCount: (json['participant_count'] as num?)?.toInt() ?? 0,
    description: json['description'] as String? ?? '',
    coverImage: json['cover_image'] as String?,
    participantAvatars: (json['participant_avatars'] as List<dynamic>? ?? [])
        .whereType<String>()
        .toList(),
    capacity: (json['capacity'] as num?)?.toInt() ?? 50,
    isLive: json['is_live'] as bool? ?? true,
    isPopular: json['is_popular'] as bool? ?? false,
    isPrivate: json['is_private'] as bool? ?? false,
    isPendingApproval: json['is_pending_approval'] as bool? ?? false,
  );

  final String id;
  final String title;
  final String language;
  final int participantCount;
  final String description;

  /// Room picture (URL, or asset path in dummy data).
  final String? coverImage;

  /// Image URLs (or asset paths in dummy data) of a few participants.
  final List<String> participantAvatars;

  /// Maximum people allowed in the room.
  final int capacity;
  final bool isLive;
  final bool isPopular;

  /// Private rooms need host approval to join.
  final bool isPrivate;

  /// The user asked to join and is waiting for the host.
  final bool isPendingApproval;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'language': language,
    'participant_count': participantCount,
    'description': description,
    'cover_image': coverImage,
    'participant_avatars': participantAvatars,
    'capacity': capacity,
    'is_live': isLive,
    'is_popular': isPopular,
    'is_private': isPrivate,
    'is_pending_approval': isPendingApproval,
  };

  RoomModel copyWith({
    String? id,
    String? title,
    String? language,
    int? participantCount,
    String? description,
    String? coverImage,
    List<String>? participantAvatars,
    int? capacity,
    bool? isLive,
    bool? isPopular,
    bool? isPrivate,
    bool? isPendingApproval,
  }) => RoomModel(
    id: id ?? this.id,
    title: title ?? this.title,
    language: language ?? this.language,
    participantCount: participantCount ?? this.participantCount,
    description: description ?? this.description,
    coverImage: coverImage ?? this.coverImage,
    participantAvatars: participantAvatars ?? this.participantAvatars,
    capacity: capacity ?? this.capacity,
    isLive: isLive ?? this.isLive,
    isPopular: isPopular ?? this.isPopular,
    isPrivate: isPrivate ?? this.isPrivate,
    isPendingApproval: isPendingApproval ?? this.isPendingApproval,
  );
}
