import 'package:get/get.dart';

import 'package:vanglish/features/dashboard/sub_features/active_people/controllers/active_people_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/services/active_people_service.dart';

class ActivePeopleBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ActivePeopleService(Get.find()), fenix: true)
      ..lazyPut(() => ActivePeopleController(Get.find()));
  }
}
