import 'package:get/get.dart';

import 'package:vanglish/features/dashboard/sub_features/home/controllers/home_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/home/services/home_service.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => HomeService(Get.find()), fenix: true)
      ..lazyPut(() => HomeController(service: Get.find()));
  }
}
