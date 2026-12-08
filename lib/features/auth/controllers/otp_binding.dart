import 'package:get/get.dart';

import 'package:vanglish/features/auth/controllers/otp_controller.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => AuthService(Get.find()), fenix: true)
      ..lazyPut(() => OtpController(Get.find()));
  }
}
