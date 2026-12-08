import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/room_call/models/room_call_model.dart';
import 'package:vanglish/features/room_call/services/room_call_mock_data.dart';

/// Room voice/video call: state, mute all, leave.
class RoomCallService {
  RoomCallService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<void> _delay() => Future<void>.delayed(AppConstants.mockDelay);

  Future<RoomCallModel> getCall(String roomId) async {
    if (_mock) {
      await _delay();
      return RoomCallMockData.call();
    }
    final json = await _api.get(ApiEndpoints.roomCall(roomId));
    return RoomCallModel.fromJson(json as Map<String, dynamic>);
  }

  Future<void> muteAll(String roomId) async {
    if (_mock) {
      await _delay();
      return;
    }
    await _api.post(ApiEndpoints.roomCallMuteAll(roomId));
  }

  Future<void> leaveCall(String roomId) async {
    if (_mock) {
      await _delay();
      return;
    }
    await _api.post(ApiEndpoints.roomCallLeave(roomId));
  }
}
