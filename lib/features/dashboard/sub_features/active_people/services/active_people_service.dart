import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/active_people_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_filter_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/services/active_people_mock_data.dart';

/// Language partners who are online now.
class ActivePeopleService {
  ActivePeopleService(this._api);

  final ApiClient _api;

  Future<ActivePeopleModel> getActivePeople(PartnerFilterModel filter) async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      // Dummy data ignores location/gender/age; the API applies them.
      return ActivePeopleMockData.people();
    }
    final json = await _api.get(ApiEndpoints.activePeople, query: filter.toQuery());
    return ActivePeopleModel.fromJson(json as Map<String, dynamic>);
  }
}
