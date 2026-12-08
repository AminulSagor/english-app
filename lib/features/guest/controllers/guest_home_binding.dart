import 'package:get/get.dart';

import 'package:vanglish/features/guest/controllers/guest_home_controller.dart';
import 'package:vanglish/features/guest/services/guest_rooms_service.dart';

class GuestHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => GuestRoomsService(Get.find()))
      ..lazyPut(() => GuestHomeController(Get.find()));
  }
}
