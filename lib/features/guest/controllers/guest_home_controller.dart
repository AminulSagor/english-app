import 'package:get/get.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/guest/_widgets/join_prompt_dialog.dart';
import 'package:vanglish/features/guest/services/guest_rooms_service.dart';

/// Logged-out home: live rooms preview with a language filter.
class GuestHomeController extends GetxController {
  GuestHomeController(this._service);

  final GuestRoomsService _service;

  static const String allLanguages = 'All';
  static const List<String> languages = [allLanguages, 'English', 'Arabic', 'Spanish'];

  final isLoading = false.obs;
  final rooms = <RoomModel>[].obs;
  final selectedLanguage = allLanguages.obs;

  List<RoomModel> get visibleRooms {
    final language = selectedLanguage.value;
    if (language == allLanguages) return rooms;
    return rooms.where((room) => room.language == language).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchRooms();
  }

  Future<void> fetchRooms() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getLiveRooms);
      if (!result.isSuccess) return;
      rooms.assignAll(result.data ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  void selectLanguage(String language) => selectedLanguage.value = language;

  /// Guests must log in first, so joining shows the prompt.
  void onJoinRoom(RoomModel room) => Get.dialog<void>(const JoinPromptDialog());

  void goToLogin() {
    if (Get.isDialogOpen ?? false) Get.back<void>();
    Get.toNamed<void>(AppRoutes.login);
  }

  void goToSignup() {
    if (Get.isDialogOpen ?? false) Get.back<void>();
    Get.toNamed<void>(AppRoutes.signup);
  }

  void closePrompt() => Get.back<void>();
}
