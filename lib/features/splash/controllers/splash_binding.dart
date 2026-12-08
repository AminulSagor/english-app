import 'package:get/get.dart';

import 'package:vanglish/features/splash/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // put (not lazyPut): the view never reads `controller`, so a lazy one would never start.
    Get.put(SplashController(tokenStorage: Get.find(), prefs: Get.find()));
  }
}
