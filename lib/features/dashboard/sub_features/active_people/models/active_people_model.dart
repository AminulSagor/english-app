import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';

/// Response of `GET /people/active`.
class ActivePeopleModel {
  const ActivePeopleModel({this.onlineCount = 0, this.partners = const []});

  factory ActivePeopleModel.fromJson(Map<String, dynamic> json) => ActivePeopleModel(
    onlineCount: json['online_count'] as int? ?? 0,
    partners: (json['partners'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(PartnerModel.fromJson)
        .toList(),
  );

  final int onlineCount;
  final List<PartnerModel> partners;

  Map<String, dynamic> toJson() => {
    'online_count': onlineCount,
    'partners': partners.map((partner) => partner.toJson()).toList(),
  };

  ActivePeopleModel copyWith({int? onlineCount, List<PartnerModel>? partners}) => ActivePeopleModel(
    onlineCount: onlineCount ?? this.onlineCount,
    partners: partners ?? this.partners,
  );
}
