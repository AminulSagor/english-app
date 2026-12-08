/// A country choice on the sign-up form.
class CountryModel {
  const CountryModel({
    required this.code,
    required this.name,
    required this.dialCode,
    required this.flagEmoji,
    this.flagAsset,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
    code: json['code'] as String,
    name: json['name'] as String,
    dialCode: json['dial_code'] as String? ?? '',
    flagEmoji: json['flag_emoji'] as String? ?? '',
    flagAsset: json['flag_asset'] as String?,
  );

  /// ISO code, e.g. "BD".
  final String code;
  final String name;
  final String dialCode;
  final String flagEmoji;

  /// Bundled flag image, when one exists; otherwise [flagEmoji] is shown.
  final String? flagAsset;

  Map<String, dynamic> toJson() => {
    'code': code,
    'name': name,
    'dial_code': dialCode,
    'flag_emoji': flagEmoji,
    'flag_asset': flagAsset,
  };

  CountryModel copyWith({
    String? code,
    String? name,
    String? dialCode,
    String? flagEmoji,
    String? flagAsset,
  }) => CountryModel(
    code: code ?? this.code,
    name: name ?? this.name,
    dialCode: dialCode ?? this.dialCode,
    flagEmoji: flagEmoji ?? this.flagEmoji,
    flagAsset: flagAsset ?? this.flagAsset,
  );
}
