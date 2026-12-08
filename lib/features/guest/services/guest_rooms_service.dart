import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_client.dart';

/// Public list of live rooms shown to logged-out users.
class GuestRoomsService {
  GuestRoomsService(this._api);

  final ApiClient _api;

  Future<List<RoomModel>> getLiveRooms() async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return _mockRooms;
    }
    final json = await _api.get(ApiEndpoints.liveRooms);
    return (json as List<dynamic>)
        .map((item) => RoomModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static final List<RoomModel> _mockRooms = [
    RoomModel(
      id: 'r_1',
      title: 'Spoken Arabic: Daily Life Phrases',
      language: 'Arabic',
      participantCount: 42,
      participantAvatars: MockImages.avatars.sublist(0, 3),
    ),
    RoomModel(
      id: 'r_2',
      title: 'Business Idioms Masterclass',
      language: 'English',
      participantCount: 158,
      participantAvatars: MockImages.avatars.sublist(3, 5),
    ),
    RoomModel(
      id: 'r_3',
      title: 'Weekend Cultural Exchange',
      language: 'Multilingual',
      participantCount: 210,
      participantAvatars: MockImages.avatars.sublist(5, 8),
      isPopular: true,
    ),
    RoomModel(
      id: 'r_4',
      title: 'Conversational Spanish for Travel',
      language: 'Spanish',
      participantCount: 37,
      participantAvatars: MockImages.avatars.sublist(1, 4),
    ),
    RoomModel(
      id: 'r_5',
      title: 'Morning Coffee: Casual English Chats',
      language: 'English',
      participantCount: 64,
      participantAvatars: MockImages.avatars.sublist(4, 7),
    ),
  ];
}
