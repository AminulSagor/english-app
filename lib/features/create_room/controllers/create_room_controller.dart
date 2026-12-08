import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/create_room/models/create_room_request_model.dart';
import 'package:vanglish/features/create_room/models/language_option_model.dart';
import 'package:vanglish/features/create_room/models/room_topic.dart';
import 'package:vanglish/features/create_room/models/skill_level.dart';
import 'package:vanglish/features/create_room/services/create_room_service.dart';

abstract final class CreateRoomFields {
  static const name = 'room_name';
}

/// Wizard steps, in order.
enum CreateRoomStep { language, topic, settings, review }

/// Four-step "Create Room" wizard: language, topic, settings, review.
class CreateRoomController extends GetxController {
  CreateRoomController(this._service);

  final CreateRoomService _service;

  final formKey = GlobalKey<FormBuilderState>();

  final step = CreateRoomStep.language.obs;
  final isLoading = false.obs;
  final isSubmitting = false.obs;

  final languages = <LanguageOptionModel>[].obs;
  final languageQuery = ''.obs;
  final selectedLanguage = Rxn<LanguageOptionModel>();

  final topicQuery = ''.obs;
  final selectedTopic = Rxn<RoomTopic>();

  final roomName = ''.obs;
  final skillLevel = SkillLevel.intermediate.obs;
  final isPrivate = false.obs;

  bool get isLastStep => step.value == CreateRoomStep.review;

  List<LanguageOptionModel> get _filteredLanguages {
    final text = languageQuery.value.trim().toLowerCase();
    if (text.isEmpty) return languages;
    return languages.where((item) => item.name.toLowerCase().contains(text)).toList();
  }

  List<LanguageOptionModel> get recommendedLanguages =>
      _filteredLanguages.where((item) => item.isRecommended).toList();

  List<LanguageOptionModel> get otherLanguages =>
      _filteredLanguages.where((item) => !item.isRecommended).toList();

  List<RoomTopic> get visibleTopics {
    final text = topicQuery.value.trim().toLowerCase();
    if (text.isEmpty) return RoomTopic.values;
    return RoomTopic.values.where((item) => item.label.toLowerCase().contains(text)).toList();
  }

  /// The picked preset, or what the user typed.
  String get topic => selectedTopic.value?.label ?? topicQuery.value.trim();

  String get topicHashtag {
    final preset = selectedTopic.value;
    if (preset != null) return '#${preset.hashtag}';
    return '#${topic.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '')}';
  }

  @override
  void onInit() {
    super.onInit();
    fetchLanguages();
  }

  Future<void> fetchLanguages() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getLanguages);
      if (!result.isSuccess) return;
      languages.assignAll(result.data ?? []);
      selectedLanguage.value ??= languages.firstOrNull;
    } finally {
      isLoading.value = false;
    }
  }

  void onLanguageQueryChanged(String value) => languageQuery.value = value;

  void selectLanguage(LanguageOptionModel language) => selectedLanguage.value = language;

  /// Typing a topic replaces any preset choice.
  void onTopicQueryChanged(String value) {
    topicQuery.value = value;
    selectedTopic.value = null;
  }

  void selectTopic(RoomTopic value) =>
      selectedTopic.value = selectedTopic.value == value ? null : value;

  void selectSkillLevel(SkillLevel value) => skillLevel.value = value;

  void setPrivate({required bool value}) => isPrivate.value = value;

  void goTo(CreateRoomStep value) => step.value = value;

  void next() {
    switch (step.value) {
      case CreateRoomStep.language:
        if (selectedLanguage.value == null) {
          AppSnackbar.info('Choose a language to continue.');
          return;
        }
      case CreateRoomStep.topic:
        if (topic.isEmpty) {
          AppSnackbar.info('Pick a topic or type your own.');
          return;
        }
      case CreateRoomStep.settings:
        final form = formKey.currentState;
        if (form == null || !form.saveAndValidate()) return;
        roomName.value = (form.value[CreateRoomFields.name] as String? ?? '').trim();
      case CreateRoomStep.review:
        publish();
        return;
    }
    step.value = CreateRoomStep.values[step.value.index + 1];
  }

  void back() {
    if (step.value == CreateRoomStep.language) {
      close();
      return;
    }
    step.value = CreateRoomStep.values[step.value.index - 1];
  }

  void close() => Get.back<void>();

  Future<void> publish() async {
    final language = selectedLanguage.value;
    if (isSubmitting.value || language == null) return;
    isSubmitting.value = true;
    try {
      final request = CreateRoomRequestModel(
        name: roomName.value,
        languageCode: language.code,
        topic: topic,
        skillLevel: skillLevel.value,
        isPrivate: isPrivate.value,
      );
      final result = await ApiErrorHandler.call(
        () => _service.createRoom(request, languageName: language.name),
      );
      if (!result.isSuccess || result.data == null) return;
      await Get.offNamed<void>(AppRoutes.createRoomSuccess, arguments: result.data);
    } finally {
      isSubmitting.value = false;
    }
  }
}
