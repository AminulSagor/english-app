import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';

/// Overlapping round avatars followed by a "+N" bubble.
class StackedAvatars extends StatelessWidget {
  const StackedAvatars({
    required this.images,
    required this.totalCount,
    super.key,
    this.size = 40,
    this.overlap = 12,
    this.ringWidth = 4,
  });

  final List<String> images;

  /// Total people; the bubble shows `totalCount - images.length`.
  final int totalCount;

  /// Avatar diameter in design units.
  final double size;
  final double overlap;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    final remaining = totalCount - images.length;
    final step = (size - overlap).r;
    final items = [
      for (final image in images)
        AppAvatar(image: image, size: size, ringColor: AppPalette.surface, ringWidth: ringWidth),
      if (remaining > 0) _MoreBubble(count: remaining, size: size, ringWidth: ringWidth),
    ];

    return SizedBox(
      width: items.isEmpty ? 0 : (items.length - 1) * step + size.r,
      height: size.r,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < items.length; i++) Positioned(left: i * step, child: items[i]),
        ],
      ),
    );
  }
}

class _MoreBubble extends StatelessWidget {
  const _MoreBubble({required this.count, required this.size, required this.ringWidth});

  final int count;
  final double size;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppPalette.surfaceHigh,
        boxShadow: [BoxShadow(color: AppPalette.surface, spreadRadius: ringWidth.r)],
      ),
      child: Text('+$count', style: AppTextStyles.caption),
    );
  }
}
