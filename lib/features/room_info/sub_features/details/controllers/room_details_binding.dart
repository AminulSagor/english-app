import 'package:get/get.dart';

import 'package:vanglish/features/room_info/services/room_info_service.dart';
import 'package:vanglish/features/room_info/sub_features/details/controllers/room_details_controller.dart';

class RoomDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => RoomInfoService(Get.find()), fenix: true)
      ..lazyPut(() => RoomDetailsController(Get.find()));
  }
}
