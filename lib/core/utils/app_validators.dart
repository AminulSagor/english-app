import 'package:flutter/widgets.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import 'package:vanglish/core/constants/app_constants.dart';

/// Shared form validators, built on form_builder_validators.
abstract final class AppValidators {
  static final RegExp _phonePattern = RegExp(r'^\+?[0-9]{10,15}$');

  static FormFieldValidator<String> required({String? message}) =>
      FormBuilderValidators.required(errorText: message ?? 'This field is required');

  static FormFieldValidator<String> email() => FormBuilderValidators.compose([
    FormBuilderValidators.required(errorText: 'Email is required'),
    FormBuilderValidators.email(errorText: 'Enter a valid email address'),
  ]);

  static FormFieldValidator<String> password() => FormBuilderValidators.compose([
    FormBuilderValidators.required(errorText: 'Password is required'),
    FormBuilderValidators.minLength(
      AppConstants.passwordMinLength,
      errorText: 'Use at least ${AppConstants.passwordMinLength} characters',
    ),
  ]);

  static FormFieldValidator<String> phone() => FormBuilderValidators.compose([
    FormBuilderValidators.required(errorText: 'Phone number is required'),
    (value) {
      final cleaned = value?.replaceAll(RegExp(r'[\s-]'), '') ?? '';
      return _phonePattern.hasMatch(cleaned) ? null : 'Enter a valid phone number';
    },
  ]);

  static FormFieldValidator<String> otp() => FormBuilderValidators.compose([
    FormBuilderValidators.required(errorText: 'Enter the code'),
    FormBuilderValidators.equalLength(
      AppConstants.otpLength,
      errorText: 'Enter all ${AppConstants.otpLength} digits',
    ),
  ]);

  /// Checks that the value matches another field, e.g. confirm password.
  static FormFieldValidator<String> matches(
    String? Function() other, {
    String message = 'Passwords do not match',
  }) =>
      (value) => value == other() ? null : message;
}
