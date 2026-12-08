import 'package:get/get.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/room_call/services/room_call_service.dart';

/// People in the call, grouped into hosts/admins and speakers.
class CallParticipantsController extends GetxController {
  CallParticipantsController(this._service);

  final RoomCallService _service;

  late final RoomModel room;

  final isLoading = false.obs;
  final participants = <MemberModel>[].obs;
  final query = ''.obs;

  List<MemberModel> get _filtered {
    final text = query.value.trim().toLowerCase();
    if (text.isEmpty) return participants;
    return participants.where((member) => member.name.toLowerCase().contains(text)).toList();
  }

  List<MemberModel> get admins =>
      _filtered.where((member) => member.role == MemberRole.admin).toList();

  List<MemberModel> get speakers =>
      _filtered.where((member) => member.role != MemberRole.admin).toList();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'Room', language: '', participantCount: 0);
    fetchParticipants();
  }

  Future<void> fetchParticipants() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getCall(room.id));
      if (result.isSuccess) participants.assignAll(result.data?.participants ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) => query.value = value;

  void openMenu(MemberModel member) =>
      AppSnackbar.info('Options for ${member.name} are coming soon.');
}
