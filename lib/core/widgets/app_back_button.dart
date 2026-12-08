import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// Purple back arrow from Figma. Goes back by default.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onPressed, this.color});

  final VoidCallback? onPressed;

  /// Overrides the Figma arrow colour.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? () => Get.back<void>(),
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      icon: AppSvgIcon(AppIcons.arrowBack, width: 16, height: 16, color: color),
    );
  }
}
