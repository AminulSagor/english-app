import 'package:get/get.dart';

import 'package:vanglish/features/direct_chat/controllers/direct_chat_controller.dart';
import 'package:vanglish/features/direct_chat/services/direct_chat_service.dart';

class DirectChatBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => DirectChatService(Get.find()), fenix: true)
      ..lazyPut(() => DirectChatController(Get.find()));
  }
}
