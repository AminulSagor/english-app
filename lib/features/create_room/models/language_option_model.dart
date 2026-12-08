/// A language a room can be held in.
class LanguageOptionModel {
  const LanguageOptionModel({required this.code, required this.name, this.isRecommended = false});

  factory LanguageOptionModel.fromJson(Map<String, dynamic> json) => LanguageOptionModel(
    code: json['code'] as String? ?? '',
    name: json['name'] as String? ?? '',
    isRecommended: json['is_recommended'] as bool? ?? false,
  );

  /// ISO 639-1 code, e.g. "en".
  final String code;
  final String name;
  final bool isRecommended;

  Map<String, dynamic> toJson() => {'code': code, 'name': name, 'is_recommended': isRecommended};

  LanguageOptionModel copyWith({String? code, String? name, bool? isRecommended}) =>
      LanguageOptionModel(
        code: code ?? this.code,
        name: name ?? this.name,
        isRecommended: isRecommended ?? this.isRecommended,
      );
}
