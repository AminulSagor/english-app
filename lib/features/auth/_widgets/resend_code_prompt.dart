import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/auth/controllers/otp_controller.dart';

/// "Didn't receive the code? Click to Resend" with a cooldown timer.
class ResendCodePrompt extends GetView<OtpController> {
  const ResendCodePrompt({super.key, this.stacked = false, this.large = true});

  /// Put the action under the prompt instead of beside it.
  final bool stacked;

  /// 16pt text instead of 14pt.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final base = large ? AppTextStyles.bodyLarge : AppTextStyles.bodyMedium;
    final prompt = Text(
      "Didn't receive the code?",
      style: base.copyWith(
        color: AppPalette.textSecondary,
        fontWeight: large ? FontWeight.w500 : FontWeight.w400,
      ),
    );

    final action = Obx(() {
      final seconds = controller.resendSeconds.value;
      final label = seconds > 0 ? 'Resend in ${seconds}s' : 'Click to Resend';
      return GestureDetector(
        onTap: controller.canResend ? controller.resend : null,
        child: Text(
          label,
          style: base.copyWith(
            color: seconds > 0
                ? AppPalette.textHint
                : (large ? AppPalette.primary : AppPalette.primaryMid),
            fontWeight: large ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      );
    });

    if (stacked) {
      return Column(mainAxisSize: MainAxisSize.min, children: [prompt, action]);
    }
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpacing.xxs.w,
      children: [prompt, action],
    );
  }
}
