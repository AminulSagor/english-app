import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/services/my_rooms_mock_data.dart';

/// Rooms the user belongs to, recently visited rooms, and join requests.
class MyRoomsService {
  MyRoomsService(this._api);

  final ApiClient _api;

  Future<List<RoomModel>> getMyRooms() async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return MyRoomsMockData.rooms;
    }
    final json = await _api.get(ApiEndpoints.myRooms);
    return _parse(json);
  }

  Future<List<RoomModel>> getRecentRooms() async {
    if (EnvConfig.useMockData) return MyRoomsMockData.recentRooms;
    final json = await _api.get(ApiEndpoints.myRooms, query: {'recent': true});
    return _parse(json);
  }

  /// Asks to join a private room; the host must approve.
  Future<void> requestToJoin(String roomId) async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(ApiEndpoints.roomJoin(roomId));
  }

  static List<RoomModel> _parse(Object? json) => (json as List<dynamic>? ?? [])
      .whereType<Map<String, dynamic>>()
      .map(RoomModel.fromJson)
      .toList();
}
