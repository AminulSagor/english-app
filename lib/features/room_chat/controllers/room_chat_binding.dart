import 'package:get/get.dart';

import 'package:vanglish/features/room_chat/controllers/room_chat_controller.dart';
import 'package:vanglish/features/room_chat/services/room_chat_service.dart';

class RoomChatBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => RoomChatService(Get.find()), fenix: true)
      ..lazyPut(() => RoomChatController(Get.find()));
  }
}
