import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/dashboard/controllers/dashboard_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/home_feed_model.dart';
import 'package:vanglish/features/dashboard/sub_features/home/services/home_service.dart';

/// Logged-in home tab: offer, active people, recent rooms and the room feed.
class HomeController extends GetxController {
  HomeController({required HomeService service}) : _service = service;

  final HomeService _service;

  static const String allLanguages = 'All';
  static const List<String> languages = [
    allLanguages,
    'English',
    'Arabic',
    'Hindi',
    'Bengali',
    'Spanish',
  ];

  final isLoading = false.obs;
  final feed = const HomeFeedModel().obs;
  final selectedLanguage = allLanguages.obs;
  final searchQuery = ''.obs;
  final searchController = TextEditingController();

  /// Rooms filtered by the selected language and the search text.
  List<RoomModel> get visibleRooms {
    final language = selectedLanguage.value;
    final query = searchQuery.value.trim().toLowerCase();
    return feed.value.rooms.where((room) {
      final matchesLanguage = language == allLanguages || room.language == language;
      final matchesQuery = query.isEmpty || room.title.toLowerCase().contains(query);
      return matchesLanguage && matchesQuery;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchFeed();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchFeed() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getFeed);
      if (result.isSuccess && result.data != null) feed.value = result.data!;
    } finally {
      isLoading.value = false;
    }
  }

  void selectLanguage(String language) => selectedLanguage.value = language;

  void onSearchChanged(String value) => searchQuery.value = value;

  void openNotifications() => Get.toNamed<void>(AppRoutes.notifications);

  void openProfile() => Get.toNamed<void>(AppRoutes.profile);

  void onUpgrade() => Get.toNamed<void>(AppRoutes.pricing);

  void onViewAllActive() => Get.find<DashboardController>().selectTab(AppNavTab.active);

  void onCreateRoom() => Get.toNamed<void>(AppRoutes.createRoom);

  void onOpenRoom(RoomModel room) => Get.toNamed<void>(AppRoutes.roomChat, arguments: room);

  void onJoinRoom(RoomModel room) => Get.toNamed<void>(AppRoutes.roomChat, arguments: room);
}
