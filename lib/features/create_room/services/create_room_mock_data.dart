import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/features/create_room/models/create_room_request_model.dart';
import 'package:vanglish/features/create_room/models/language_option_model.dart';

/// Dummy data used while `USE_MOCK_DATA=true`.
abstract final class CreateRoomMockData {
  static const languages = [
    LanguageOptionModel(code: 'en', name: 'English', isRecommended: true),
    LanguageOptionModel(code: 'fr', name: 'French', isRecommended: true),
    LanguageOptionModel(code: 'es', name: 'Spanish'),
    LanguageOptionModel(code: 'de', name: 'German'),
    LanguageOptionModel(code: 'it', name: 'Italian'),
    LanguageOptionModel(code: 'ja', name: 'Japanese'),
    LanguageOptionModel(code: 'pt', name: 'Portuguese'),
    LanguageOptionModel(code: 'bn', name: 'Bengali'),
  ];

  static RoomModel created(CreateRoomRequestModel request, String languageName) => RoomModel(
    id: 'room_${DateTime.now().millisecondsSinceEpoch}',
    title: request.name,
    language: languageName,
    participantCount: 15,
    description: request.topic,
    participantAvatars: MockImages.avatars.sublist(0, 3),
    isLive: true,
    isPrivate: request.isPrivate,
  );
}
