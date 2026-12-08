import 'package:get/get.dart';

import 'package:vanglish/features/dashboard/controllers/dashboard_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/controllers/active_people_binding.dart';
import 'package:vanglish/features/dashboard/sub_features/home/controllers/home_binding.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/controllers/messages_binding.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/controllers/my_rooms_binding.dart';

/// Registers the shell and every tab it hosts.
class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(DashboardController.new);
    HomeBinding().dependencies();
    MessagesBinding().dependencies();
    MyRoomsBinding().dependencies();
    ActivePeopleBinding().dependencies();
  }
}
