import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/auth/controllers/auth_session_helper.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/models/otp_args_model.dart';
import 'package:vanglish/features/auth/models/register_request_model.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';
import 'package:vanglish/features/auth/sub_features/signup/models/country_model.dart';
import 'package:vanglish/features/auth/sub_features/signup/services/country_data.dart';

abstract final class SignupFields {
  static const String fullName = 'full_name';
  static const String email = 'email';
  static const String phone = 'phone';
  static const String username = 'username';
  static const String thana = 'thana';
  static const String district = 'district';
  static const String password = 'password';
}

class SignupController extends GetxController {
  SignupController(this._authService);

  final AuthService _authService;

  final formKey = GlobalKey<FormBuilderState>();
  final method = ContactMethod.email.obs;
  final country = CountryData.bangladesh.obs;
  final isSubmitting = false.obs;
  final isSocialLoading = false.obs;

  List<CountryModel> get countries => CountryData.countries;

  void selectMethod(ContactMethod value) => method.value = value;

  void selectCountry(CountryModel value) => country.value = value;

  Future<void> register() async {
    AuthSessionHelper.hideKeyboard();
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) return;

    final values = form.value;
    String read(String field) => (values[field] as String? ?? '').trim();

    final isEmail = method.value == ContactMethod.email;
    final identifier = read(isEmail ? SignupFields.email : SignupFields.phone);
    final request = RegisterRequestModel(
      method: method.value,
      fullName: read(SignupFields.fullName),
      identifier: identifier,
      username: read(SignupFields.username),
      countryCode: country.value.code,
      thana: read(SignupFields.thana),
      district: read(SignupFields.district),
      password: values[SignupFields.password] as String,
    );

    isSubmitting.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _authService.register(request));
      if (!result.isSuccess) return;
      await Get.toNamed<void>(
        AppRoutes.signupOtp,
        arguments: OtpArgsModel(
          purpose: OtpPurpose.signup,
          destination: identifier,
          method: method.value,
        ),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> socialSignup(SocialProvider provider) async {
    isSocialLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _authService.socialLogin(provider));
      if (!result.isSuccess) return;
      await AuthSessionHelper.saveSession(result.data!);
      await Get.offAllNamed<void>(AppRoutes.registrationSuccess);
    } finally {
      isSocialLoading.value = false;
    }
  }

  void goToLogin() => Get.offNamed<void>(AppRoutes.login);
}
