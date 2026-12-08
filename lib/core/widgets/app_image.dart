import 'package:flutter/material.dart';

import 'package:vanglish/core/theme/app_palette.dart';

/// Asset or network image with a grey placeholder.
class AppImage extends StatelessWidget {
  const AppImage({required this.image, super.key, this.fit = BoxFit.cover});

  final String? image;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    const placeholder = ColoredBox(
      color: AppPalette.surfaceHigh,
      child: Center(child: Icon(Icons.person, color: AppPalette.textHint)),
    );
    return switch (image) {
      null || '' => placeholder,
      final path when path.startsWith('http') => Image.network(
        path,
        fit: fit,
        errorBuilder: (_, _, _) => placeholder,
      ),
      final path => Image.asset(path, fit: fit, errorBuilder: (_, _, _) => placeholder),
    };
  }
}
