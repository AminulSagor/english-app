/// Subscription tier shown as the badge on "Profile & Settings".
enum PlanTier {
  free('free', 'FREE PLAN'),
  pro('pro', 'PRO PLAN');

  const PlanTier(this.apiValue, this.badge);

  final String apiValue;
  final String badge;

  static PlanTier fromApi(String? value) => value == pro.apiValue ? pro : free;
}

/// The signed-in user's profile.
class ProfileModel {
  const ProfileModel({
    required this.id,
    required this.fullName,
    required this.handle,
    this.avatar,
    this.plan = PlanTier.free,
    this.minutesLeft = 0,
    this.email = '',
    this.phone = '',
    this.country,
    this.division,
    this.district,
    this.languageCodes = const [],
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    id: json['id'].toString(),
    fullName: json['full_name'] as String? ?? '',
    handle: json['handle'] as String? ?? '',
    avatar: json['avatar'] as String?,
    plan: PlanTier.fromApi(json['plan'] as String?),
    minutesLeft: json['minutes_left'] as int? ?? 0,
    email: json['email'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    country: json['country'] as String?,
    division: json['division'] as String?,
    district: json['district'] as String?,
    languageCodes: (json['languages'] as List<dynamic>? ?? []).whereType<String>().toList(),
  );

  final String id;
  final String fullName;

  /// Unique name without the "@".
  final String handle;
  final String? avatar;
  final PlanTier plan;
  final int minutesLeft;
  final String email;
  final String phone;
  final String? country;
  final String? division;
  final String? district;

  /// Languages the user wants to learn, as ISO codes.
  final List<String> languageCodes;

  Map<String, dynamic> toJson() => {
    'id': id,
    'full_name': fullName,
    'handle': handle,
    'avatar': avatar,
    'plan': plan.apiValue,
    'minutes_left': minutesLeft,
    'email': email,
    'phone': phone,
    'country': country,
    'division': division,
    'district': district,
    'languages': languageCodes,
  };

  ProfileModel copyWith({
    String? id,
    String? fullName,
    String? handle,
    String? avatar,
    PlanTier? plan,
    int? minutesLeft,
    String? email,
    String? phone,
    String? country,
    String? division,
    String? district,
    List<String>? languageCodes,
    bool clearDivision = false,
  }) => ProfileModel(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    handle: handle ?? this.handle,
    avatar: avatar ?? this.avatar,
    plan: plan ?? this.plan,
    minutesLeft: minutesLeft ?? this.minutesLeft,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    country: country ?? this.country,
    division: clearDivision ? null : division ?? this.division,
    district: clearDivision ? null : district ?? this.district,
    languageCodes: languageCodes ?? this.languageCodes,
  );
}
