import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/create_room/models/create_room_request_model.dart';
import 'package:vanglish/features/create_room/models/language_option_model.dart';
import 'package:vanglish/features/create_room/services/create_room_mock_data.dart';

/// Languages for new rooms, and room creation.
class CreateRoomService {
  CreateRoomService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<void> _delay() => Future<void>.delayed(AppConstants.mockDelay);

  Future<List<LanguageOptionModel>> getLanguages() async {
    if (_mock) {
      await _delay();
      return CreateRoomMockData.languages;
    }
    final json = await _api.get(ApiEndpoints.roomLanguages);
    return (json as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(LanguageOptionModel.fromJson)
        .toList();
  }

  /// [languageName] is only used to fill the dummy response.
  Future<RoomModel> createRoom(
    CreateRoomRequestModel request, {
    required String languageName,
  }) async {
    if (_mock) {
      await _delay();
      return CreateRoomMockData.created(request, languageName);
    }
    final json = await _api.post(ApiEndpoints.rooms, data: request.toJson());
    return RoomModel.fromJson(json as Map<String, dynamic>);
  }
}
