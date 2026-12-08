import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';
import 'package:vanglish/features/profile/sub_features/overview/_widgets/profile_identity.dart';
import 'package:vanglish/features/profile/sub_features/overview/_widgets/settings_tile.dart';
import 'package:vanglish/features/profile/sub_features/overview/_widgets/upgrade_offer_card.dart';
import 'package:vanglish/features/profile/sub_features/overview/controllers/profile_controller.dart';

/// Figma "Profile & Settings" (free and pro variants).
class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  static const _skeleton = ProfileModel(id: 'skeleton', fullName: 'Your name', handle: 'handle');

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: AppSpacing.md.h);
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        current: AppNavTab.home,
        onSelected: controller.onNavSelected,
      ),
      body: Obx(() {
        final isLoading = controller.isLoading.value || controller.profile.value == null;
        final profile = controller.profile.value ?? _skeleton;
        return Column(
          children: [
            AppTopBar(
              title: 'Profile & Settings',
              trailing: _PlanBadge(plan: profile.plan),
            ),
            Expanded(
              child: Skeletonizer(
                enabled: isLoading,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.md.w,
                    AppSpacing.lg.h,
                    AppSpacing.md.w,
                    AppSpacing.xl.h,
                  ),
                  children: [
                    ProfileIdentity(profile: profile),
                    SizedBox(height: AppSpacing.lg.h),
                    if (profile.plan == PlanTier.free) ...[
                      UpgradeOfferCard(onUpgrade: controller.openPricing),
                      gap,
                    ],
                    SettingsGroup(
                      children: [
                        SettingsTile(
                          icon: Icons.photo_camera_outlined,
                          label: 'Modify Profile & Name',
                          onTap: controller.openEditProfile,
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.sm.h),
                    SettingsGroup(
                      children: [
                        SettingsTile(
                          icon: Icons.badge_outlined,
                          label: 'Personal Information',
                          onTap: controller.openPersonalInfo,
                        ),
                      ],
                    ),
                    gap,
                    SettingsGroup(
                      label: 'LEARNING PREFERENCES',
                      children: [
                        SettingsTile(
                          icon: Icons.language_rounded,
                          label: 'Interested Language',
                          onTap: controller.openLanguages,
                        ),
                      ],
                    ),
                    gap,
                    SettingsGroup(
                      label: 'STUDIO STORE',
                      children: [
                        SettingsTile(
                          icon: Icons.storefront_outlined,
                          label: 'Pricing Plans',
                          subtitle: 'View and upgrade your plans',
                          onTap: controller.openPricing,
                        ),
                      ],
                    ),
                    gap,
                    SettingsGroup(
                      label: 'SECURITY & ACCOUNT',
                      children: [
                        SettingsTile(
                          icon: Icons.lock_outline_rounded,
                          label: 'Change Password',
                          onTap: controller.openChangePassword,
                        ),
                        SettingsTile(
                          icon: Icons.logout_rounded,
                          label: 'Log Out',
                          onTap: controller.logout,
                        ),
                        SettingsTile(
                          icon: Icons.delete_outline_rounded,
                          label: 'Delete Account',
                          isDestructive: true,
                          onTap: controller.confirmDelete,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _PlanBadge extends StatelessWidget {
  const _PlanBadge({required this.plan});

  final PlanTier plan;

  @override
  Widget build(BuildContext context) {
    final isPro = plan == PlanTier.pro;
    return Container(
      margin: EdgeInsets.only(right: AppSpacing.xs.w),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: AppSpacing.xxs.h),
      decoration: BoxDecoration(
        color: isPro ? AppPalette.primaryMid : AppPalette.navActiveBackground,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        plan.badge,
        style: AppTextStyles.caption.copyWith(
          color: isPro ? AppPalette.onPrimary : AppPalette.primaryMid,
        ),
      ),
    );
  }
}
