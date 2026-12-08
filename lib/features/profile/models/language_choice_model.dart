/// A language on the "Interested Language" screen.
class LanguageChoiceModel {
  const LanguageChoiceModel({
    required this.code,
    required this.nativeName,
    required this.englishName,
    this.note = '',
  });

  factory LanguageChoiceModel.fromJson(Map<String, dynamic> json) => LanguageChoiceModel(
    code: json['code'] as String? ?? '',
    nativeName: json['native_name'] as String? ?? '',
    englishName: json['english_name'] as String? ?? '',
    note: json['note'] as String? ?? '',
  );

  final String code;

  /// e.g. "Español".
  final String nativeName;

  /// e.g. "Spanish".
  final String englishName;

  /// Small line under the name, e.g. "Spanish interface".
  final String note;

  /// "Español (Spanish)", or just "English" when both are the same.
  String get displayName => nativeName == englishName ? englishName : '$nativeName ($englishName)';

  Map<String, dynamic> toJson() => {
    'code': code,
    'native_name': nativeName,
    'english_name': englishName,
    'note': note,
  };

  LanguageChoiceModel copyWith({
    String? code,
    String? nativeName,
    String? englishName,
    String? note,
  }) => LanguageChoiceModel(
    code: code ?? this.code,
    nativeName: nativeName ?? this.nativeName,
    englishName: englishName ?? this.englishName,
    note: note ?? this.note,
  );
}
