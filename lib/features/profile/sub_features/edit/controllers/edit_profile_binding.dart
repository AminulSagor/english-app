import 'package:get/get.dart';

import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/edit/controllers/edit_profile_controller.dart';

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ProfileService(Get.find()), fenix: true)
      ..lazyPut(() => EditProfileController(Get.find()));
  }
}
