import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// Tabs of the logged-in app, in bottom-nav order.
enum AppNavTab {
  home('Home', AppIcons.navHomeOutline, AppIcons.navHome, 16, 18),
  message('Message', AppIcons.navMessage, AppIcons.navMessage, 20, 20),
  myRooms('My Rooms', AppIcons.navRooms, AppIcons.navRooms, 18, 18),
  active('Active', AppIcons.navActive, AppIcons.navActive, 22, 16);

  const AppNavTab(this.label, this.icon, this.activeIcon, this.iconWidth, this.iconHeight);

  final String label;
  final String icon;
  final String activeIcon;
  final double iconWidth;
  final double iconHeight;
}

/// Floating white bottom bar with rounded top corners (Figma "Nav").
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({required this.current, required this.onSelected, super.key});

  final AppNavTab current;
  final ValueChanged<AppNavTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.vertical(top: Radius.circular(AppRadius.navBar.r));
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.surface.withValues(alpha: 0.95),
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(color: AppPalette.navShadow, offset: Offset(0, -12), blurRadius: 48),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: AppSpacing.lg.h),
        child: Padding(
          padding: EdgeInsets.fromLTRB(23.w, AppSpacing.xs.h, 23.w, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final tab in AppNavTab.values)
                _NavItem(tab: tab, isActive: tab == current, onTap: () => onSelected(tab)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.tab, required this.isActive, required this.onTap});

  final AppNavTab tab;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppPalette.accent : AppPalette.navInactive;
    final radius = BorderRadius.circular(AppRadius.full);

    return Semantics(
      button: true,
      selected: isActive,
      label: tab.label,
      child: Material(
        color: isActive ? AppPalette.navActiveBackground : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: (isActive ? AppSpacing.lg : AppSpacing.md).w,
              vertical: AppSpacing.xs.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 20.r,
                  child: Center(
                    child: AppSvgIcon(
                      isActive ? tab.activeIcon : tab.icon,
                      width: tab.iconWidth,
                      height: tab.iconHeight,
                      color: color,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.xxs.h),
                Text(tab.label, style: AppTextStyles.caption.copyWith(color: color)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
