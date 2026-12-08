import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/_widgets/create_room_progress.dart';
import 'package:vanglish/features/create_room/_widgets/language_step.dart';
import 'package:vanglish/features/create_room/_widgets/review_step.dart';
import 'package:vanglish/features/create_room/_widgets/settings_step.dart';
import 'package:vanglish/features/create_room/_widgets/topic_step.dart';
import 'package:vanglish/features/create_room/_widgets/wizard_bottom_bar.dart';

/// Figma "Create Room - Step 1" to "Step 4".
class CreateRoomView extends GetView<CreateRoomController> {
  const CreateRoomView({super.key});

  /// Steps plus the success screen, as dashes in the progress bar.
  static const _progressDots = 5;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final step = controller.step.value;
      return PopScope(
        canPop: step == CreateRoomStep.language,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) controller.back();
        },
        child: Scaffold(
          bottomNavigationBar: WizardBottomBar(
            nextLabel: controller.isLastStep ? 'PUBLISH ROOM' : 'NEXT',
            isLoading: controller.isSubmitting.value,
            onBack: controller.back,
            onNext: controller.next,
          ),
          body: Column(
            children: [
              AppTopBar(title: 'Create Room', onBack: controller.back, onClose: controller.close),
              SizedBox(height: AppSpacing.md.h),
              CreateRoomProgress(current: step.index, total: _progressDots),
              Expanded(
                // Keeps typed text and scroll position when moving between steps.
                child: IndexedStack(
                  index: step.index,
                  children: const [LanguageStep(), TopicStep(), SettingsStep(), ReviewStep()],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
