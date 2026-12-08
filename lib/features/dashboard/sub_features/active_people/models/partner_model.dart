/// Gender options used by the partner filter.
enum Gender {
  male('male', 'Male'),
  female('female', 'Female'),
  other('other', 'Other');

  const Gender(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static Gender? fromApi(String? value) {
    for (final gender in values) {
      if (gender.apiValue == value) return gender;
    }
    return null;
  }
}

/// A language partner who is online now.
class PartnerModel {
  const PartnerModel({
    required this.id,
    required this.name,
    this.avatar,
    this.countryCode = '',
    this.languages = const [],
    this.isOnline = true,
  });

  factory PartnerModel.fromJson(Map<String, dynamic> json) => PartnerModel(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    avatar: json['avatar'] as String?,
    countryCode: json['country_code'] as String? ?? '',
    languages: (json['languages'] as List<dynamic>? ?? []).whereType<String>().toList(),
    isOnline: json['is_online'] as bool? ?? true,
  );

  final String id;
  final String name;
  final String? avatar;

  /// ISO 3166 code shown beside the name, e.g. "BD".
  final String countryCode;

  /// Languages they speak, e.g. ["English", "Spanish"].
  final List<String> languages;
  final bool isOnline;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'avatar': avatar,
    'country_code': countryCode,
    'languages': languages,
    'is_online': isOnline,
  };

  PartnerModel copyWith({
    String? id,
    String? name,
    String? avatar,
    String? countryCode,
    List<String>? languages,
    bool? isOnline,
  }) => PartnerModel(
    id: id ?? this.id,
    name: name ?? this.name,
    avatar: avatar ?? this.avatar,
    countryCode: countryCode ?? this.countryCode,
    languages: languages ?? this.languages,
    isOnline: isOnline ?? this.isOnline,
  );
}
