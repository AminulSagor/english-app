import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/active_people_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';

/// Dummy partners used while `USE_MOCK_DATA=true`.
abstract final class ActivePeopleMockData {
  static ActivePeopleModel people() => ActivePeopleModel(
    onlineCount: 248,
    partners: [
      const PartnerModel(
        id: 'p_arif',
        name: 'Arif Ahmed',
        avatar: MockImages.arif,
        countryCode: 'BD',
        languages: ['English', 'Spanish'],
      ),
      PartnerModel(
        id: 'p_sarah',
        name: 'Sarah Jenkins',
        avatar: MockImages.activeUsers[1],
        countryCode: 'US',
        languages: const ['English', 'Bengali'],
      ),
      PartnerModel(
        id: 'p_moinul',
        name: 'Moinul Islam',
        avatar: MockImages.avatars[1],
        countryCode: 'BD',
        languages: const ['Arabic', 'English'],
      ),
      PartnerModel(
        id: 'p_priya',
        name: 'Priya Sharma',
        avatar: MockImages.activeUsers[3],
        countryCode: 'IN',
        languages: const ['Hindi', 'Bengali'],
      ),
    ],
  );
}
