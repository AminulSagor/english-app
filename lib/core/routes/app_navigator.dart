import 'package:get/get.dart';

import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';

/// Navigation shared by screens that show the bottom nav outside the dashboard.
abstract final class AppNavigator {
  /// Returns to the dashboard with [tab] selected.
  static Future<void>? openTab(AppNavTab tab) =>
      Get.offAllNamed<void>(AppRoutes.home, arguments: tab);
}
