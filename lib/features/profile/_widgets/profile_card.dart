import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';

/// White rounded card used by the profile forms.
class ProfileCard extends StatelessWidget {
  const ProfileCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.feedShadow, blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      child: child,
    );
  }
}
