import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/inbox_model.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/services/messages_mock_data.dart';

/// Loads the Messages tab.
class MessagesService {
  MessagesService(this._api);

  final ApiClient _api;

  Future<InboxModel> getInbox() async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return MessagesMockData.inbox(DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.inbox);
    return InboxModel.fromJson(json as Map<String, dynamic>);
  }
}
