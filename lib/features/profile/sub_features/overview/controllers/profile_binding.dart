import 'package:get/get.dart';

import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/overview/controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ProfileService(Get.find()), fenix: true)
      ..lazyPut(() => ProfileController(service: Get.find(), tokenStorage: Get.find()));
  }
}
