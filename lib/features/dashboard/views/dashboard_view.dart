import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/dashboard/controllers/dashboard_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/views/active_people_tab_view.dart';
import 'package:vanglish/features/dashboard/sub_features/home/views/home_tab_view.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/views/messages_tab_view.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/views/my_rooms_tab_view.dart';

/// Logged-in shell: the selected tab plus the floating bottom nav.
class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: controller.currentTab.value.index,
          children: const [
            HomeTabView(),
            MessagesTabView(),
            MyRoomsTabView(),
            ActivePeopleTabView(),
          ],
        ),
        bottomNavigationBar: AppBottomNav(
          current: controller.currentTab.value,
          onSelected: controller.selectTab,
        ),
      ),
    );
  }
}
