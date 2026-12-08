import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/home_feed_model.dart';
import 'package:vanglish/features/dashboard/sub_features/home/services/home_mock_data.dart';

/// Loads the logged-in home feed.
class HomeService {
  HomeService(this._api);

  final ApiClient _api;

  Future<HomeFeedModel> getFeed() async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return HomeMockData.feed;
    }
    final json = await _api.get(ApiEndpoints.homeFeed);
    return HomeFeedModel.fromJson(json as Map<String, dynamic>);
  }
}
