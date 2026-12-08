import 'package:get/get.dart';

import 'package:vanglish/core/widgets/app_bottom_nav.dart';

/// Holds the selected bottom-nav tab of the logged-in app.
class DashboardController extends GetxController {
  final currentTab = AppNavTab.home.obs;

  @override
  void onInit() {
    super.onInit();
    // Other screens can open a tab with Get.offAllNamed(AppRoutes.home, arguments: AppNavTab.x).
    final initial = Get.arguments;
    if (initial is AppNavTab) currentTab.value = initial;
  }

  void selectTab(AppNavTab tab) => currentTab.value = tab;
}
