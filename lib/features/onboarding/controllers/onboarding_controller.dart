import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/storage/prefs_storage.dart';

/// Three intro pages shown on first launch.
class OnboardingController extends GetxController {
  OnboardingController(this._prefs);

  final PrefsStorage _prefs;

  static const int pageCount = 3;
  static const Duration _pageAnimation = Duration(milliseconds: 350);

  final pageController = PageController();
  final currentPage = 0.obs;

  bool get isLastPage => currentPage.value == pageCount - 1;

  void onPageChanged(int index) => currentPage.value = index;

  Future<void> next() async {
    if (isLastPage) return joinCommunity();
    await pageController.nextPage(duration: _pageAnimation, curve: Curves.easeOutCubic);
  }

  Future<void> skip() async {
    await _prefs.setOnboardingSeen();
    await Get.offAllNamed<void>(AppRoutes.guestHome);
  }

  /// Last page: go to guest home with sign-up on top.
  Future<void> joinCommunity() async {
    await _prefs.setOnboardingSeen();
    Get.offAllNamed<void>(AppRoutes.guestHome);
    await Get.toNamed<void>(AppRoutes.signup);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
