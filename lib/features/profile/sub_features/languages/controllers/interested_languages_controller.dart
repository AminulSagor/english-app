import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/profile/models/language_choice_model.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';
import 'package:vanglish/features/profile/services/profile_service.dart';

/// "Interested Language": pick the languages to practise.
class InterestedLanguagesController extends GetxController {
  InterestedLanguagesController(this._service);

  /// Rows shown before "See more".
  static const collapsedCount = 7;

  final ProfileService _service;

  final isLoading = false.obs;
  final isSaving = false.obs;
  final options = <LanguageChoiceModel>[].obs;
  final selectedCodes = <String>[].obs;
  final query = ''.obs;
  final showAll = false.obs;

  late final ProfileModel original;

  List<LanguageChoiceModel> get selectedOptions =>
      options.where((option) => selectedCodes.contains(option.code)).toList();

  List<LanguageChoiceModel> get _filtered {
    final text = query.value.trim().toLowerCase();
    if (text.isEmpty) return options;
    return options
        .where(
          (option) =>
              option.englishName.toLowerCase().contains(text) ||
              option.nativeName.toLowerCase().contains(text),
        )
        .toList();
  }

  /// While searching, every match is shown.
  List<LanguageChoiceModel> get visibleOptions {
    final list = _filtered;
    if (showAll.value || query.value.trim().isNotEmpty) return list;
    return list.take(collapsedCount).toList();
  }

  bool get canShowMore =>
      !showAll.value && query.value.trim().isEmpty && options.length > collapsedCount;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    original = args is ProfileModel ? args : const ProfileModel(id: 'me', fullName: '', handle: '');
    selectedCodes.assignAll(original.languageCodes);
    fetchOptions();
  }

  Future<void> fetchOptions() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getLanguageOptions);
      if (result.isSuccess) options.assignAll(result.data ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) => query.value = value;

  void toggle(String code) =>
      selectedCodes.contains(code) ? selectedCodes.remove(code) : selectedCodes.add(code);

  void showMore() => showAll.value = true;

  void cancel() => Get.back<void>();

  Future<void> save() async {
    if (isSaving.value) return;
    if (selectedCodes.isEmpty) {
      AppSnackbar.info('Pick at least one language.');
      return;
    }
    isSaving.value = true;
    try {
      final result = await ApiErrorHandler.call(
        () => _service.updateLanguages(selectedCodes.toList()),
      );
      if (!result.isSuccess || result.data == null) return;
      Get.back<ProfileModel>(result: result.data);
      AppSnackbar.success('Languages saved.');
    } finally {
      isSaving.value = false;
    }
  }
}
