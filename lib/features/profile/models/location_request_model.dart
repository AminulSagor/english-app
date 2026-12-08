/// Body of `PUT /me/location`.
class LocationRequestModel {
  const LocationRequestModel({
    required this.country,
    required this.email,
    required this.phone,
    this.division,
    this.district,
  });

  factory LocationRequestModel.fromJson(Map<String, dynamic> json) => LocationRequestModel(
    country: json['country'] as String? ?? '',
    email: json['email'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    division: json['division'] as String?,
    district: json['district'] as String?,
  );

  final String country;
  final String email;
  final String phone;
  final String? division;
  final String? district;

  Map<String, dynamic> toJson() => {
    'country': country,
    'email': email,
    'phone': phone,
    'division': ?division,
    'district': ?district,
  };

  LocationRequestModel copyWith({
    String? country,
    String? email,
    String? phone,
    String? division,
    String? district,
  }) => LocationRequestModel(
    country: country ?? this.country,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    division: division ?? this.division,
    district: district ?? this.district,
  );
}
