import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/room_info/models/join_request_model.dart';
import 'package:vanglish/features/room_info/models/room_details_model.dart';
import 'package:vanglish/features/room_info/services/room_info_mock_data.dart';

/// Room profile, members, join requests and leaving.
class RoomInfoService {
  RoomInfoService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<void> _delay() => Future<void>.delayed(AppConstants.mockDelay);

  Future<RoomDetailsModel> getDetails(String roomId) async {
    if (_mock) {
      await _delay();
      return RoomInfoMockData.details(DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.roomDetails(roomId));
    return RoomDetailsModel.fromJson(json as Map<String, dynamic>);
  }

  Future<List<MemberModel>> getMembers(String roomId) async {
    if (_mock) {
      await _delay();
      return RoomInfoMockData.members(DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.roomMembers(roomId));
    return (json as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(MemberModel.fromJson)
        .toList();
  }

  Future<List<JoinRequestModel>> getJoinRequests(String roomId) async {
    if (_mock) {
      await _delay();
      return RoomInfoMockData.requests(DateTime.now());
    }
    final json = await _api.get(ApiEndpoints.roomJoinRequests(roomId));
    return (json as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(JoinRequestModel.fromJson)
        .toList();
  }

  /// Approves or declines a join request.
  Future<void> respondToRequest(String roomId, String requestId, {required bool approve}) async {
    if (_mock) {
      await _delay();
      return;
    }
    await _api.post(
      ApiEndpoints.roomJoinRequest(roomId, requestId),
      data: {'action': approve ? 'approve' : 'decline'},
    );
  }

  Future<void> leaveRoom(String roomId) async {
    if (_mock) {
      await _delay();
      return;
    }
    await _api.post(ApiEndpoints.roomLeave(roomId));
  }
}
