import 'package:get/get.dart';

import 'package:vanglish/features/auth/services/auth_service.dart';
import 'package:vanglish/features/auth/sub_features/login/controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => AuthService(Get.find()), fenix: true)
      ..lazyPut(() => LoginController(authService: Get.find(), prefs: Get.find()));
  }
}
