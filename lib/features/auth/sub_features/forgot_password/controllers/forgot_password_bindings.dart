import 'package:get/get.dart';

import 'package:vanglish/features/auth/services/auth_service.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/controllers/forgot_password_controller.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/controllers/set_new_password_controller.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => AuthService(Get.find()), fenix: true)
      ..lazyPut(() => ForgotPasswordController(Get.find()));
  }
}

class SetNewPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => AuthService(Get.find()), fenix: true)
      ..lazyPut(() => SetNewPasswordController(Get.find()));
  }
}
