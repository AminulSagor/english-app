/// A person shown in the "Active Now" strip.
class ActiveUserModel {
  const ActiveUserModel({required this.id, required this.name, this.avatar, this.isOnline = true});

  factory ActiveUserModel.fromJson(Map<String, dynamic> json) => ActiveUserModel(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    avatar: json['avatar'] as String?,
    isOnline: json['is_online'] as bool? ?? true,
  );

  final String id;
  final String name;

  /// Image URL (or asset path in dummy data).
  final String? avatar;
  final bool isOnline;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'avatar': avatar,
    'is_online': isOnline,
  };

  ActiveUserModel copyWith({String? id, String? name, String? avatar, bool? isOnline}) =>
      ActiveUserModel(
        id: id ?? this.id,
        name: name ?? this.name,
        avatar: avatar ?? this.avatar,
        isOnline: isOnline ?? this.isOnline,
      );
}
