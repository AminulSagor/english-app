import 'package:get/get.dart';

import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/room_info/services/room_info_service.dart';

/// Full member list with search.
class RoomMembersController extends GetxController {
  RoomMembersController(this._service);

  final RoomInfoService _service;

  late final RoomModel room;

  final isLoading = false.obs;
  final members = <MemberModel>[].obs;
  final query = ''.obs;

  int get onlineCount => members.where((member) => member.isOnline).length;

  List<MemberModel> get visibleMembers {
    final text = query.value.trim().toLowerCase();
    if (text.isEmpty) return members;
    return members.where((member) => member.name.toLowerCase().contains(text)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'Room', language: '', participantCount: 0);
    fetchMembers();
  }

  Future<void> fetchMembers() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getMembers(room.id));
      if (result.isSuccess) members.assignAll(result.data ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) => query.value = value;

  void openMemberMenu(MemberModel member) =>
      AppSnackbar.info('Member options for ${member.name} are coming soon.');

  void messageMember(MemberModel member) =>
      Get.toNamed<void>(AppRoutes.directChat, arguments: member);

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);
}
