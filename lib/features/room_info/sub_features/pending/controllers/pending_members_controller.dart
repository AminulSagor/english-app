import 'package:get/get.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/room_info/models/join_request_model.dart';
import 'package:vanglish/features/room_info/services/room_info_service.dart';

/// Join requests waiting for host approval.
class PendingMembersController extends GetxController {
  PendingMembersController(this._service);

  final RoomInfoService _service;

  late final RoomModel room;

  final isLoading = false.obs;
  final requests = <JoinRequestModel>[].obs;
  final processingIds = <String>{}.obs;
  final query = ''.obs;

  List<JoinRequestModel> get visibleRequests {
    final text = query.value.trim().toLowerCase();
    if (text.isEmpty) return requests;
    return requests.where((request) => request.name.toLowerCase().contains(text)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'Room', language: '', participantCount: 0);
    fetchRequests();
  }

  Future<void> fetchRequests() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getJoinRequests(room.id));
      if (result.isSuccess) requests.assignAll(result.data ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) => query.value = value;

  Future<void> respond(JoinRequestModel request, {required bool approve}) async {
    if (processingIds.contains(request.id)) return;
    processingIds.add(request.id);
    try {
      final result = await ApiErrorHandler.call(
        () => _service.respondToRequest(room.id, request.id, approve: approve),
      );
      if (!result.isSuccess) return;
      requests.removeWhere((item) => item.id == request.id);
      AppSnackbar.info(
        approve
            ? '${request.name} joined ${room.title}.'
            : 'Request from ${request.name} declined.',
      );
    } finally {
      processingIds.remove(request.id);
    }
  }

  void showRequestInfo(JoinRequestModel request) =>
      AppSnackbar.info('Profile of ${request.name} is coming soon.');

  void close() => Get.back<void>();

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);
}
