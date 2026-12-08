import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';
import 'package:vanglish/features/profile/services/profile_service.dart';
import 'package:vanglish/features/profile/sub_features/edit/_widgets/profile_updated_dialog.dart';

abstract final class EditProfileFields {
  static const name = 'full_name';
  static const handle = 'handle';
}

/// "Modify Profile": photo framing, display name and handle.
class EditProfileController extends GetxController {
  EditProfileController(this._service);

  static const double minZoom = 1;
  static const double maxZoom = 3;
  static const double zoomStep = 0.1;

  final ProfileService _service;

  final formKey = GlobalKey<FormBuilderState>();
  final isSaving = false.obs;
  final zoom = minZoom.obs;

  late final ProfileModel original;
  double _pinchStartZoom = minZoom;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    original = args is ProfileModel ? args : const ProfileModel(id: 'me', fullName: '', handle: '');
  }

  void setZoom(double value) => zoom.value = value.clamp(minZoom, maxZoom);

  void zoomIn() => setZoom(zoom.value + zoomStep);

  void zoomOut() => setZoom(zoom.value - zoomStep);

  void startPinch() => _pinchStartZoom = zoom.value;

  void updatePinch(double scale) => setZoom(_pinchStartZoom * scale);

  void choosePhoto() => AppSnackbar.info('Choosing a new photo is coming soon.');

  /// Puts every field back to the saved values.
  void reset() {
    zoom.value = minZoom;
    formKey.currentState?.patchValue({
      EditProfileFields.name: original.fullName,
      EditProfileFields.handle: original.handle,
    });
  }

  void cancel() => Get.back<void>();

  Future<void> save() async {
    final form = formKey.currentState;
    if (isSaving.value || form == null || !form.saveAndValidate()) return;
    isSaving.value = true;
    try {
      final result = await ApiErrorHandler.call(
        () => _service.updateIdentity(
          fullName: (form.value[EditProfileFields.name] as String).trim(),
          handle: (form.value[EditProfileFields.handle] as String).trim().toLowerCase(),
        ),
      );
      if (!result.isSuccess || result.data == null) return;
      final updated = result.data!;
      await Get.dialog<void>(
        ProfileUpdatedDialog(onDismiss: () => Get.back<void>()),
        barrierDismissible: false,
      );
      Get.back<ProfileModel>(result: updated);
    } finally {
      isSaving.value = false;
    }
  }
}
