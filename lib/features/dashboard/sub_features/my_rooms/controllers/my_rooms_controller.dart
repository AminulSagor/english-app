import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/services/my_rooms_service.dart';

/// "My Rooms" tab: rooms the user belongs to, with search and filters.
class MyRoomsController extends GetxController {
  MyRoomsController({required MyRoomsService service}) : _service = service;

  final MyRoomsService _service;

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
  final rooms = <RoomModel>[].obs;
  final recentRooms = <RoomModel>[].obs;
  final selectedLanguage = allLanguages.obs;
  final searchQuery = ''.obs;

  /// Room ids with a join request being sent.
  final joiningIds = <String>{}.obs;
  final searchController = TextEditingController();

  // Dummy until the profile API exists.
  String get userAvatar => MockImages.me;

  List<RoomModel> get visibleRooms {
    final language = selectedLanguage.value;
    final query = searchQuery.value.trim().toLowerCase();
    return rooms.where((room) {
      final matchesLanguage = language == allLanguages || room.language == language;
      final matchesQuery = query.isEmpty || room.title.toLowerCase().contains(query);
      return matchesLanguage && matchesQuery;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchRooms();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchRooms() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        ApiErrorHandler.call(_service.getMyRooms),
        ApiErrorHandler.call(_service.getRecentRooms, showError: false),
      ]);
      if (results[0].isSuccess) rooms.assignAll(results[0].data ?? []);
      if (results[1].isSuccess) recentRooms.assignAll(results[1].data ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  void selectLanguage(String language) => selectedLanguage.value = language;

  void onSearchChanged(String value) => searchQuery.value = value;

  /// Public rooms open directly; private rooms send a join request first.
  Future<void> onJoinRoom(RoomModel room) async {
    if (room.isPendingApproval || joiningIds.contains(room.id)) return;
    if (!room.isPrivate) {
      await Get.toNamed<void>(AppRoutes.roomChat, arguments: room);
      return;
    }
    joiningIds.add(room.id);
    try {
      final result = await ApiErrorHandler.call(() => _service.requestToJoin(room.id));
      if (!result.isSuccess) return;
      final index = rooms.indexWhere((item) => item.id == room.id);
      if (index >= 0) rooms[index] = room.copyWith(isPendingApproval: true);
      AppSnackbar.success('Request sent. The host will review it soon.');
    } finally {
      joiningIds.remove(room.id);
    }
  }

  void onOpenRoom(RoomModel room) => Get.toNamed<void>(AppRoutes.roomChat, arguments: room);

  void openNotifications() => Get.toNamed<void>(AppRoutes.notifications);

  void openProfile() => Get.toNamed<void>(AppRoutes.profile);

  void onCreateRoom() => Get.toNamed<void>(AppRoutes.createRoom);
}
