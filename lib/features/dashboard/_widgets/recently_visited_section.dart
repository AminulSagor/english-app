import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/features/dashboard/_widgets/home_section_header.dart';

/// "Recently Visited" story-style room bubbles with scroll arrows.
class RecentlyVisitedSection extends StatefulWidget {
  const RecentlyVisitedSection({required this.rooms, required this.onOpen, super.key});

  final List<RoomModel> rooms;
  final ValueChanged<RoomModel> onOpen;

  @override
  State<RecentlyVisitedSection> createState() => _RecentlyVisitedSectionState();
}

class _RecentlyVisitedSectionState extends State<RecentlyVisitedSection> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Scrolls one "page" of bubbles left (-1) or right (1).
  void _page(int direction) {
    if (!_scroll.hasClients) return;
    final position = _scroll.position;
    final target = (position.pixels + direction * position.viewportDimension * 0.75).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    _scroll.animateTo(target, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeSectionHeader(
          title: 'Recently Visited',
          titleTrailing: Container(
            width: 6.r,
            height: 6.r,
            decoration: const BoxDecoration(color: AppPalette.primaryMid, shape: BoxShape.circle),
          ),
          action: Row(
            children: [
              _ArrowButton(
                icon: AppIcons.chevronLeftXs,
                tooltip: 'Scroll left',
                onTap: () => _page(-1),
              ),
              SizedBox(width: AppSpacing.xs.w),
              _ArrowButton(
                icon: AppIcons.chevronRightXs,
                tooltip: 'Scroll right',
                filled: true,
                onTap: () => _page(1),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.md.h),
        SizedBox(
          height: 108.r,
          child: ListView.separated(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w),
            itemCount: widget.rooms.length,
            separatorBuilder: (_, _) => SizedBox(width: 20.w),
            itemBuilder: (_, index) {
              final room = widget.rooms[index];
              return _RoomBubble(room: room, onTap: () => widget.onOpen(room));
            },
          ),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.filled = false,
  });

  final String icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: filled ? AppPalette.primaryMid : Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 19.r,
            child: Center(child: AppSvgIcon(icon, width: 4.3, height: 7)),
          ),
        ),
      ),
    );
  }
}

class _RoomBubble extends StatelessWidget {
  const _RoomBubble({required this.room, required this.onTap});

  final RoomModel room;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.xxs.r),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(2.r),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppPalette.storyRingGradient,
              ),
              child: AppAvatar(
                image: room.coverImage,
                size: 64,
                ringColor: AppPalette.surface,
                ringWidth: 2,
              ),
            ),
            SizedBox(height: AppSpacing.xs.r),
            Text(room.title, style: AppTextStyles.labelTiny),
          ],
        ),
      ),
    );
  }
}
