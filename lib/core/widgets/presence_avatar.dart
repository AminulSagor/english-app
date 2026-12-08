import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';

/// Avatar with a green (online) or grey (offline) dot at the bottom-right.
class PresenceAvatar extends StatelessWidget {
  const PresenceAvatar({
    required this.image,
    required this.isOnline,
    super.key,
    this.size = 48,
    this.showOffline = true,
  });

  final String? image;
  final bool isOnline;
  final double size;

  /// Draw a grey dot when offline (otherwise no dot).
  final bool showOffline;

  @override
  Widget build(BuildContext context) {
    final dot = (size * 0.27).r;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppAvatar(image: image, size: size),
        if (isOnline || showOffline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                color: isOnline ? AppPalette.online : AppPalette.surfaceDim,
                shape: BoxShape.circle,
                border: Border.all(color: AppPalette.surface, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
