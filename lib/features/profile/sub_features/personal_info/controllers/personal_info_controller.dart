import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/location_data.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/profile/models/location_request_model.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';
import 'package:vanglish/features/profile/services/profile_service.dart';

abstract final class PersonalInfoFields {
  static const email = 'email';
  static const phone = 'phone';
}

/// "Personal Information": location and contact details.
class PersonalInfoController extends GetxController {
  PersonalInfoController(this._service);

  final ProfileService _service;

  final formKey = GlobalKey<FormBuilderState>();
  final isSaving = false.obs;

  final country = Rxn<String>();
  final division = Rxn<String>();
  final district = Rxn<String>();

  late final ProfileModel original;

  bool get hasDivisions => LocationData.hasDivisions(country.value);

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    original = args is ProfileModel ? args : const ProfileModel(id: 'me', fullName: '', handle: '');
    country.value = original.country;
    division.value = original.division;
    district.value = original.district;
  }

  void setCountry(String? value) {
    country.value = value;
    division.value = null;
    district.value = null;
  }

  void setDivision(String? value) {
    division.value = value;
    district.value = LocationData.districtsOf(value).firstOrNull;
  }

  void setDistrict(String? value) => district.value = value;

  void cancel() => Get.back<void>();

  Future<void> save() async {
    final form = formKey.currentState;
    if (isSaving.value || form == null || !form.saveAndValidate()) return;
    final selectedCountry = country.value;
    if (selectedCountry == null) {
      AppSnackbar.info('Choose your country.');
      return;
    }
    isSaving.value = true;
    try {
      final request = LocationRequestModel(
        country: selectedCountry,
        division: hasDivisions ? division.value : null,
        district: hasDivisions ? district.value : null,
        email: (form.value[PersonalInfoFields.email] as String).trim(),
        phone: (form.value[PersonalInfoFields.phone] as String).trim(),
      );
      final result = await ApiErrorHandler.call(() => _service.updateLocation(request));
      if (!result.isSuccess || result.data == null) return;
      Get.back<ProfileModel>(result: result.data);
      AppSnackbar.success('Changes saved successfully');
    } finally {
      isSaving.value = false;
    }
  }
}
