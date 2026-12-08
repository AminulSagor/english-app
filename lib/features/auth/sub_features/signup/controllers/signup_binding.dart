import 'package:get/get.dart';

import 'package:vanglish/features/auth/services/auth_service.dart';
import 'package:vanglish/features/auth/sub_features/signup/controllers/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => AuthService(Get.find()), fenix: true)
      ..lazyPut(() => SignupController(Get.find()));
  }
}
