import 'package:get/get.dart';

import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/password/controllers/change_password_controller.dart';

class ChangePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ProfileService(Get.find()), fenix: true)
      ..lazyPut(() => ChangePasswordController(Get.find()));
  }
}
