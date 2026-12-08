import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/constants/location_data.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/_widgets/partner_filter_sheet.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/active_people_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_filter_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/services/active_people_service.dart';

/// "Active People" tab: find an online partner and say hi.
class ActivePeopleController extends GetxController {
  ActivePeopleController(this._service);

  final ActivePeopleService _service;

  static const String allLanguages = 'All';
  static const List<String> languages = [
    allLanguages,
    'English',
    'Bengali',
    'Spanish',
    'Arabic',
    'Hindi',
  ];

  final isLoading = false.obs;
  final people = const ActivePeopleModel().obs;
  final selectedLanguage = allLanguages.obs;
  final query = ''.obs;

  /// Applied filter, and the copy being edited in the sheet.
  final filter = const PartnerFilterModel().obs;
  final draft = const PartnerFilterModel().obs;

  // Shown in the header until the profile API supplies one.
  final String userAvatar = MockImages.me;

  List<PartnerModel> get visiblePartners {
    final text = query.value.trim().toLowerCase();
    final language = selectedLanguage.value;
    return people.value.partners.where((partner) {
      final matchesLanguage = language == allLanguages || partner.languages.contains(language);
      final matchesText = text.isEmpty || partner.name.toLowerCase().contains(text);
      return matchesLanguage && matchesText;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchPeople();
  }

  Future<void> fetchPeople() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getActivePeople(filter.value));
      if (result.isSuccess && result.data != null) people.value = result.data!;
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) => query.value = value;

  void selectLanguage(String value) => selectedLanguage.value = value;

  void openFilters() {
    draft.value = filter.value;
    Get.bottomSheet<void>(PartnerFilterSheet(controller: this), isScrollControlled: true);
  }

  void setCountry(String? value) =>
      draft.value = draft.value.copyWith(country: value, clearLocation: true);

  void setDivision(String? value) => draft.value = draft.value.copyWith(
    division: value,
    district: LocationData.districtsOf(value).firstOrNull,
  );

  void setDistrict(String? value) => draft.value = draft.value.copyWith(district: value);

  void setGender(Gender value) => draft.value = draft.value.gender == value
      ? draft.value.copyWith(clearGender: true)
      : draft.value.copyWith(gender: value);

  void setAgeRange(int min, int max) =>
      draft.value = draft.value.copyWith(minAge: min, maxAge: max);

  void resetFilters() => draft.value = const PartnerFilterModel();

  void applyFilters() {
    filter.value = draft.value;
    Get.back<void>();
    fetchPeople();
  }

  void sayHi(PartnerModel partner) => Get.toNamed<void>(
    AppRoutes.directChat,
    arguments: MemberModel(
      id: partner.id,
      name: partner.name,
      avatar: partner.avatar,
      isOnline: partner.isOnline,
    ),
  );

  void openNotifications() => Get.toNamed<void>(AppRoutes.notifications);

  void openProfile() => Get.toNamed<void>(AppRoutes.profile);
}
