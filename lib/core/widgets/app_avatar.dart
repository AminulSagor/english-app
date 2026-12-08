import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';

/// Round user photo. Accepts a network URL or a bundled asset path
/// (dummy data uses asset paths).
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    required this.image,
    super.key,
    this.size = 40,
    this.ringColor,
    this.ringWidth = 0,
  });

  final String? image;

  /// Diameter in design units.
  final double size;

  /// Optional outer ring, e.g. white ring in stacked avatars.
  final Color? ringColor;
  final double ringWidth;

  bool get _isNetwork => image?.startsWith('http') ?? false;

  @override
  Widget build(BuildContext context) {
    final dimension = size.r;
    final placeholder = ColoredBox(
      color: AppPalette.surfaceHigh,
      child: Icon(Icons.person, color: AppPalette.textHint, size: dimension * 0.6),
    );

    final Widget picture = switch (image) {
      null || '' => placeholder,
      final path when _isNetwork => Image.network(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder,
      ),
      final path => Image.asset(path, fit: BoxFit.cover),
    };

    return Container(
      width: dimension,
      height: dimension,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: ringColor == null
            ? null
            : [BoxShadow(color: ringColor!, spreadRadius: ringWidth.r)],
      ),
      child: ClipOval(child: picture),
    );
  }
}
