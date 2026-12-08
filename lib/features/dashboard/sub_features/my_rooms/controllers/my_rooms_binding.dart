import 'package:get/get.dart';

import 'package:vanglish/features/dashboard/sub_features/my_rooms/controllers/my_rooms_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/services/my_rooms_service.dart';

class MyRoomsBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => MyRoomsService(Get.find()), fenix: true)
      ..lazyPut(() => MyRoomsController(service: Get.find()));
  }
}
