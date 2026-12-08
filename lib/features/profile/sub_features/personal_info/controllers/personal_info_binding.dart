import 'package:get/get.dart';

import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/personal_info/controllers/personal_info_controller.dart';

class PersonalInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ProfileService(Get.find()), fenix: true)
      ..lazyPut(() => PersonalInfoController(Get.find()));
  }
}
