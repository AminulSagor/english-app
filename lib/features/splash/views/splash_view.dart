import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_logo.dart';
import 'package:vanglish/features/splash/controllers/splash_controller.dart';

/// Brief launch screen while the app decides where to go.
class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLogo(size: 96),
            SizedBox(height: AppSpacing.md.h),
            Text(AppConstants.appName, style: AppTextStyles.displayLarge),
          ],
        ),
      ),
    );
  }
}
