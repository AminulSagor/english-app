/// Someone asking to join a private room.
class JoinRequestModel {
  const JoinRequestModel({
    required this.id,
    required this.name,
    required this.requestedAt,
    this.avatar,
  });

  factory JoinRequestModel.fromJson(Map<String, dynamic> json) => JoinRequestModel(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    requestedAt: DateTime.tryParse(json['requested_at'] as String? ?? '') ?? DateTime.now(),
    avatar: json['avatar'] as String?,
  );

  final String id;
  final String name;
  final DateTime requestedAt;
  final String? avatar;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'requested_at': requestedAt.toIso8601String(),
    'avatar': avatar,
  };

  JoinRequestModel copyWith({String? id, String? name, DateTime? requestedAt, String? avatar}) =>
      JoinRequestModel(
        id: id ?? this.id,
        name: name ?? this.name,
        requestedAt: requestedAt ?? this.requestedAt,
        avatar: avatar ?? this.avatar,
      );
}
