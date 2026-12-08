import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/custom_text_field.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/sub_features/signup/_widgets/country_picker_field.dart';
import 'package:vanglish/features/auth/sub_features/signup/controllers/signup_controller.dart';

/// Registration fields + "Register" button.
class SignupForm extends GetView<SignupController> {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: AppSpacing.md.h);

    return FormBuilder(
      key: controller.formKey,
      child: Column(
        children: [
          _WhiteField(
            name: SignupFields.fullName,
            hint: 'Full Name',
            validator: AppValidators.required(message: 'Enter your full name'),
            keyboardType: TextInputType.name,
          ),
          gap,
          Obx(
            () => controller.method.value == ContactMethod.email
                ? _WhiteField(
                    key: const ValueKey(SignupFields.email),
                    name: SignupFields.email,
                    hint: 'Email Address',
                    validator: AppValidators.email(),
                    keyboardType: TextInputType.emailAddress,
                  )
                : _WhiteField(
                    key: const ValueKey(SignupFields.phone),
                    name: SignupFields.phone,
                    hint: 'Phone Number',
                    validator: AppValidators.phone(),
                    keyboardType: TextInputType.phone,
                  ),
          ),
          gap,
          _WhiteField(
            name: SignupFields.username,
            hint: 'Username',
            validator: AppValidators.required(message: 'Choose a username'),
          ),
          gap,
          Obx(
            () => CountryPickerField(
              country: controller.country.value,
              countries: controller.countries,
              onChanged: controller.selectCountry,
            ),
          ),
          gap,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _WhiteField(
                  name: SignupFields.thana,
                  hint: 'Thana',
                  validator: AppValidators.required(message: 'Enter thana'),
                ),
              ),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: _WhiteField(
                  name: SignupFields.district,
                  hint: 'District',
                  validator: AppValidators.required(message: 'Enter district'),
                ),
              ),
            ],
          ),
          gap,
          _WhiteField(
            name: SignupFields.password,
            hint: 'Password',
            isPassword: true,
            validator: AppValidators.password(),
            action: TextInputAction.done,
          ),
          gap,
          Obx(
            () => CustomButton(
              label: 'Register',
              isLoading: controller.isSubmitting.value,
              onPressed: controller.register,
            ),
          ),
        ],
      ),
    );
  }
}

class _WhiteField extends StatelessWidget {
  const _WhiteField({
    required this.name,
    required this.hint,
    super.key,
    this.validator,
    this.keyboardType,
    this.isPassword = false,
    this.action = TextInputAction.next,
  });

  final String name;
  final String hint;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final bool isPassword;
  final TextInputAction action;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      name: name,
      hint: hint,
      validator: validator,
      keyboardType: keyboardType,
      isPassword: isPassword,
      textInputAction: action,
      fillColor: AppPalette.surface,
      tall: true,
    );
  }
}
