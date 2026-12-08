import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';

/// "Filter Partners" sheet values; sent as query parameters.
class PartnerFilterModel {
  const PartnerFilterModel({
    this.country,
    this.division,
    this.district,
    this.gender,
    this.minAge = minAllowedAge,
    this.maxAge = maxAllowedAge,
  });

  static const int minAllowedAge = 18;
  static const int maxAllowedAge = 60;

  final String? country;
  final String? division;
  final String? district;
  final Gender? gender;
  final int minAge;
  final int maxAge;

  bool get isEmpty =>
      country == null && gender == null && minAge == minAllowedAge && maxAge == maxAllowedAge;

  Map<String, dynamic> toQuery() => {
    'country': ?country,
    'division': ?division,
    'district': ?district,
    'gender': ?gender?.apiValue,
    'min_age': minAge,
    'max_age': maxAge,
  };

  /// Pass `clearX: true` to reset a nullable field.
  PartnerFilterModel copyWith({
    String? country,
    String? division,
    String? district,
    Gender? gender,
    int? minAge,
    int? maxAge,
    bool clearLocation = false,
    bool clearDistrict = false,
    bool clearGender = false,
  }) => PartnerFilterModel(
    country: country ?? this.country,
    division: clearLocation ? null : division ?? this.division,
    district: clearLocation || clearDistrict ? null : district ?? this.district,
    gender: clearGender ? null : gender ?? this.gender,
    minAge: minAge ?? this.minAge,
    maxAge: maxAge ?? this.maxAge,
  );
}
