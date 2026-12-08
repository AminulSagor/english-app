import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/room_info/sub_features/details/controllers/room_details_controller.dart';

/// Grey segmented control: Members / Photos / Files / Links.
class RoomInfoTabs extends StatelessWidget {
  const RoomInfoTabs({required this.selected, required this.onSelected, super.key});

  final RoomInfoTab selected;
  final ValueChanged<RoomInfoTab> onSelected;

  static const Map<RoomInfoTab, String> _labels = {
    RoomInfoTab.members: 'Members',
    RoomInfoTab.photos: 'Photos',
    RoomInfoTab.files: 'Files',
    RoomInfoTab.links: 'Links',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.xxs.r),
      decoration: BoxDecoration(
        color: AppPalette.surfaceHighest,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          for (final tab in RoomInfoTab.values)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelected(tab),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tab == selected ? AppPalette.surface : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    _labels[tab]!,
                    style: AppTextStyles.titleSmall.copyWith(
                      fontSize: 13.sp,
                      color: tab == selected ? AppPalette.primaryMid : AppPalette.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
