import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/profile/models/language_choice_model.dart';
import 'package:vanglish/features/profile/models/location_request_model.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';
import 'package:vanglish/features/profile/services/profile_mock_data.dart';

/// Profile, settings, password and account deletion.
class ProfileService {
  ProfileService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<void> _delay() => Future<void>.delayed(AppConstants.mockDelay);

  Future<ProfileModel> getProfile() async {
    if (_mock) {
      await _delay();
      return ProfileMockData.profile;
    }
    final json = await _api.get(ApiEndpoints.profile);
    return ProfileModel.fromJson(json as Map<String, dynamic>);
  }

  Future<ProfileModel> updateIdentity({required String fullName, required String handle}) async {
    if (_mock) {
      await _delay();
      return ProfileMockData.profile = ProfileMockData.profile.copyWith(
        fullName: fullName,
        handle: handle,
      );
    }
    final json = await _api.patch(
      ApiEndpoints.profile,
      data: {'full_name': fullName, 'handle': handle},
    );
    return ProfileModel.fromJson(json as Map<String, dynamic>);
  }

  Future<ProfileModel> updateLocation(LocationRequestModel request) async {
    if (_mock) {
      await _delay();
      return ProfileMockData.profile = ProfileMockData.profile.copyWith(
        country: request.country,
        division: request.division,
        district: request.district,
        email: request.email,
        phone: request.phone,
        clearDivision: request.division == null,
      );
    }
    final json = await _api.put(ApiEndpoints.profileLocation, data: request.toJson());
    return ProfileModel.fromJson(json as Map<String, dynamic>);
  }

  Future<List<LanguageChoiceModel>> getLanguageOptions() async {
    if (_mock) {
      await _delay();
      return ProfileMockData.languages;
    }
    final json = await _api.get(ApiEndpoints.profileLanguageOptions);
    return (json as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .map(LanguageChoiceModel.fromJson)
        .toList();
  }

  Future<ProfileModel> updateLanguages(List<String> codes) async {
    if (_mock) {
      await _delay();
      return ProfileMockData.profile = ProfileMockData.profile.copyWith(languageCodes: codes);
    }
    final json = await _api.put(ApiEndpoints.profileLanguages, data: {'languages': codes});
    return ProfileModel.fromJson(json as Map<String, dynamic>);
  }

  Future<void> changePassword({required String current, required String next}) async {
    if (_mock) {
      await _delay();
      return;
    }
    await _api.put(
      ApiEndpoints.changePassword,
      data: {'current_password': current, 'new_password': next},
    );
  }

  Future<void> deleteAccount() async {
    if (_mock) {
      await _delay();
      return;
    }
    await _api.delete(ApiEndpoints.profile);
  }
}
