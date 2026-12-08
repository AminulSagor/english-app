import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/notifications/models/notification_model.dart';
import 'package:vanglish/features/notifications/services/notification_mock_data.dart';

/// Loads and updates the user's notifications.
class NotificationService {
  NotificationService(this._api);

  final ApiClient _api;

  Future<List<NotificationModel>> getNotifications() async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return NotificationMockData.build(DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.notifications);
    return (json as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(NotificationModel.fromJson)
        .toList();
  }

  Future<void> markAllRead() async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(ApiEndpoints.notificationsReadAll);
  }

  Future<void> dismiss(String id) async {
    if (EnvConfig.useMockData) return;
    await _api.post(ApiEndpoints.notificationDismiss(id));
  }
}
