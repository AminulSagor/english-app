import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/storage/prefs_storage.dart';
import 'package:vanglish/core/storage/token_storage.dart';

/// Decides the first screen: home, guest home, or onboarding.
class SplashController extends GetxController {
  SplashController({required TokenStorage tokenStorage, required PrefsStorage prefs})
    : _tokenStorage = tokenStorage,
      _prefs = prefs;

  final TokenStorage _tokenStorage;
  final PrefsStorage _prefs;

  @override
  void onReady() {
    super.onReady();
    _route();
  }

  Future<void> _route() async {
    await Future<void>.delayed(AppConstants.splashDuration);
    final isLoggedIn = await _tokenStorage.hasAccessToken();

    final next = switch ((isLoggedIn, _prefs.onboardingSeen)) {
      (true, _) => AppRoutes.home,
      (false, true) => AppRoutes.guestHome,
      (false, false) => AppRoutes.onboarding,
    };
    await Get.offAllNamed<void>(next);
  }
}
