import 'package:get/get.dart';

import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/languages/controllers/interested_languages_controller.dart';

class InterestedLanguagesBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ProfileService(Get.find()), fenix: true)
      ..lazyPut(() => InterestedLanguagesController(Get.find()));
  }
}
