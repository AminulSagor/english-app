import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/features/auth/_widgets/auth_footer_link.dart';
import 'package:vanglish/features/auth/sub_features/login/_widgets/brand_badge.dart';
import 'package:vanglish/features/auth/sub_features/login/_widgets/login_form_card.dart';
import 'package:vanglish/features/auth/sub_features/login/controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: AppSpacing.xs.w),
              child: const AppBackButton(),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg.w,
                  AppSpacing.md.h,
                  AppSpacing.lg.w,
                  AppSpacing.xxl.h,
                ),
                child: Column(
                  children: [
                    const BrandBadge(),
                    SizedBox(height: AppSpacing.lg.h),
                    const LoginFormCard(),
                    SizedBox(height: AppSpacing.xxl.h),
                    AuthFooterLink(
                      prompt: "Don't have an account?",
                      action: 'Sign Up',
                      onTap: controller.goToSignup,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
