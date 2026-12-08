import 'package:get/get.dart';

import 'package:vanglish/features/create_room/controllers/create_room_success_controller.dart';

class CreateRoomSuccessBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(CreateRoomSuccessController.new);
}
