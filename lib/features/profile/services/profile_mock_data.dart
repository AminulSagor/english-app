import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/features/profile/models/language_choice_model.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';

/// Dummy profile used while `USE_MOCK_DATA=true`.
abstract final class ProfileMockData {
  static ProfileModel profile = const ProfileModel(
    id: 'me',
    fullName: 'Akatsuki Sen',
    handle: 'akatsuki_sen',
    avatar: MockImages.me,
    minutesLeft: 43,
    email: 'akatsuki.sen@gmail.com',
    phone: '+880 1712-345678',
    country: 'Bangladesh',
    division: 'Dhaka',
    district: 'Dhaka',
    languageCodes: ['en', 'bn'],
  );

  // Latin-script names only, so they render with the app's bundled fonts.
  static const languages = [
    LanguageChoiceModel(
      code: 'en',
      nativeName: 'English',
      englishName: 'English',
      note: 'Default studio language',
    ),
    LanguageChoiceModel(
      code: 'bn',
      nativeName: 'Bangla',
      englishName: 'Bengali',
      note: 'Bangla interface',
    ),
    LanguageChoiceModel(
      code: 'hi',
      nativeName: 'Hindi',
      englishName: 'Hindi',
      note: 'Hindi interface',
    ),
    LanguageChoiceModel(
      code: 'es',
      nativeName: 'Español',
      englishName: 'Spanish',
      note: 'Spanish interface',
    ),
    LanguageChoiceModel(
      code: 'fr',
      nativeName: 'Français',
      englishName: 'French',
      note: 'French interface',
    ),
    LanguageChoiceModel(
      code: 'de',
      nativeName: 'Deutsch',
      englishName: 'German',
      note: 'German interface',
    ),
    LanguageChoiceModel(
      code: 'ja',
      nativeName: 'Nihongo',
      englishName: 'Japanese',
      note: 'Japanese interface',
    ),
    LanguageChoiceModel(
      code: 'ar',
      nativeName: 'Arabiya',
      englishName: 'Arabic',
      note: 'Arabic interface',
    ),
    LanguageChoiceModel(
      code: 'pt',
      nativeName: 'Português',
      englishName: 'Portuguese',
      note: 'Portuguese interface',
    ),
  ];
}
