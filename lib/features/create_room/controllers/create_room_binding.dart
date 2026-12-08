import 'package:get/get.dart';

import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/services/create_room_service.dart';

class CreateRoomBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => CreateRoomService(Get.find()), fenix: true)
      ..lazyPut(() => CreateRoomController(Get.find()));
  }
}
