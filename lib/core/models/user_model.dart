/// The signed-in user. Shared by every feature.
class UserModel {
  const UserModel({
    required this.id,
    required this.fullName,
    this.email,
    this.phone,
    this.username,
    this.avatarUrl,
    this.country,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'].toString(),
    fullName: json['full_name'] as String? ?? '',
    email: json['email'] as String?,
    phone: json['phone'] as String?,
    username: json['username'] as String?,
    avatarUrl: json['avatar_url'] as String?,
    country: json['country'] as String?,
  );

  final String id;
  final String fullName;
  final String? email;
  final String? phone;
  final String? username;
  final String? avatarUrl;
  final String? country;

  Map<String, dynamic> toJson() => {
    'id': id,
    'full_name': fullName,
    'email': email,
    'phone': phone,
    'username': username,
    'avatar_url': avatarUrl,
    'country': country,
  };

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? username,
    String? avatarUrl,
    String? country,
  }) => UserModel(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    username: username ?? this.username,
    avatarUrl: avatarUrl ?? this.avatarUrl,
    country: country ?? this.country,
  );
}
