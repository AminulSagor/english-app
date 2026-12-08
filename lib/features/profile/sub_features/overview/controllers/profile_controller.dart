import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/storage/token_storage.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';
import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/overview/_widgets/delete_account_dialog.dart';

/// "Profile & Settings": identity, plan and links to every setting.
class ProfileController extends GetxController {
  ProfileController({required ProfileService service, required TokenStorage tokenStorage})
    : _service = service,
      _tokenStorage = tokenStorage;

  final ProfileService _service;
  final TokenStorage _tokenStorage;

  final isLoading = false.obs;
  final isDeleting = false.obs;
  final profile = Rxn<ProfileModel>();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getProfile);
      if (result.isSuccess) profile.value = result.data;
    } finally {
      isLoading.value = false;
    }
  }

  /// Opens a settings screen with the profile, and keeps any update it returns.
  Future<void> _openEditor(String route) async {
    final current = profile.value;
    if (current == null) return;
    final updated = await Get.toNamed<ProfileModel?>(route, arguments: current);
    if (updated != null) profile.value = updated;
  }

  void openEditProfile() => _openEditor(AppRoutes.editProfile);

  void openPersonalInfo() => _openEditor(AppRoutes.personalInfo);

  void openLanguages() => _openEditor(AppRoutes.interestedLanguages);

  void openChangePassword() => Get.toNamed<void>(AppRoutes.changePassword);

  /// Minutes change after a purchase, so reload on return.
  Future<void> openPricing() async {
    await Get.toNamed<void>(AppRoutes.pricing);
    await fetchProfile();
  }

  void confirmDelete() => Get.dialog<void>(
    Obx(
      () => DeleteAccountDialog(
        isDeleting: isDeleting.value,
        onDelete: deleteAccount,
        onCancel: () => Get.back<void>(),
      ),
    ),
  );

  Future<void> deleteAccount() async {
    if (isDeleting.value) return;
    isDeleting.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.deleteAccount);
      if (!result.isSuccess) return;
      await _tokenStorage.clear();
      await Get.offAllNamed<void>(AppRoutes.guestHome);
      AppSnackbar.info('Your account has been deleted.');
    } finally {
      isDeleting.value = false;
    }
  }

  Future<void> logout() async {
    await _tokenStorage.clear();
    await Get.offAllNamed<void>(AppRoutes.guestHome);
  }

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);
}
