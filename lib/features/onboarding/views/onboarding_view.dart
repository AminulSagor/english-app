import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/onboarding/_widgets/connect_page.dart';
import 'package:vanglish/features/onboarding/_widgets/onboarding_page_indicator.dart';
import 'package:vanglish/features/onboarding/_widgets/practice_page.dart';
import 'package:vanglish/features/onboarding/_widgets/welcome_page.dart';
import 'package:vanglish/features/onboarding/controllers/onboarding_controller.dart';

/// Swipeable intro (Figma "Splash Screen 1–3").
class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  static const List<String> _ctaLabels = ['Get Started', 'Continue Journey', 'Join the Community'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppPalette.onboardingTop, AppPalette.background],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -90.h,
              left: -40.w,
              child: GlowBlob(
                size: 240,
                color: AppPalette.primaryLight.withValues(alpha: 0.2),
                blur: 60,
              ),
            ),
            Positioned(
              bottom: -90.h,
              right: -40.w,
              child: GlowBlob(
                size: 260,
                color: AppPalette.primaryLighter.withValues(alpha: 0.2),
                blur: 60,
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: controller.skip,
                      child: Text(
                        'Skip',
                        style: AppTextStyles.titleButton.copyWith(color: AppPalette.accent),
                      ),
                    ),
                  ),
                  Expanded(
                    child: PageView(
                      controller: controller.pageController,
                      onPageChanged: controller.onPageChanged,
                      children: const [
                        _PagePadding(child: WelcomePage()),
                        _PagePadding(horizontal: AppSpacing.lg, child: ConnectPage()),
                        _PagePadding(scrollable: false, child: PracticePage()),
                      ],
                    ),
                  ),
                  const _OnboardingFooter(labels: _ctaLabels),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PagePadding extends StatelessWidget {
  const _PagePadding({
    required this.child,
    this.horizontal = AppSpacing.xl,
    this.scrollable = true,
  });

  final Widget child;
  final double horizontal;

  /// Scroll on short screens instead of overflowing.
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final padded = Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal.w),
      child: child,
    );
    if (!scrollable) return padded;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: padded),
        ),
      ),
    );
  }
}

class _OnboardingFooter extends GetView<OnboardingController> {
  const _OnboardingFooter({required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.xl.w,
        AppSpacing.lg.h,
        AppSpacing.xl.w,
        AppSpacing.xxl.h,
      ),
      child: Obx(
        () => Column(
          children: [
            OnboardingPageIndicator(
              count: OnboardingController.pageCount,
              current: controller.currentPage.value,
            ),
            SizedBox(height: AppSpacing.xxl.h),
            CustomButton(label: labels[controller.currentPage.value], onPressed: controller.next),
          ],
        ),
      ),
    );
  }
}
