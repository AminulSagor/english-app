import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_image.dart';

/// Rounded video tile with a name chip; purple border while speaking.
class CallVideoTile extends StatelessWidget {
  const CallVideoTile({required this.member, super.key, this.isMain = false});

  final MemberModel member;

  /// Adds the "MAIN SPEAKER" badge and a larger name.
  final bool isMain;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular((isMain ? AppRadius.card : AppRadius.lg).r);
    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: member.isSpeaking ? Border.all(color: AppPalette.primaryMid, width: 3) : null,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(image: member.avatar),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppPalette.scrim],
                ),
              ),
            ),
            if (isMain)
              Positioned(
                top: AppSpacing.md.r,
                left: AppSpacing.md.r,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm.w,
                    vertical: AppSpacing.xxs.h,
                  ),
                  decoration: BoxDecoration(
                    gradient: AppPalette.primaryGradient,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    'MAIN SPEAKER',
                    style: AppTextStyles.caption.copyWith(color: AppPalette.onPrimary),
                  ),
                ),
              ),
            Positioned(
              left: AppSpacing.sm.r,
              right: AppSpacing.sm.r,
              bottom: AppSpacing.sm.r,
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      member.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: (isMain ? AppTextStyles.titleMedium : AppTextStyles.titleSmall)
                          .copyWith(color: AppPalette.onPrimary),
                    ),
                  ),
                  if (member.isMuted) ...[
                    SizedBox(width: AppSpacing.xxs.w),
                    Container(
                      padding: EdgeInsets.all(3.r),
                      decoration: const BoxDecoration(
                        color: AppPalette.live,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.mic_off_rounded, size: 12.r, color: AppPalette.onPrimary),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lavender tile showing how many more people are in the call.
class CallMoreTile extends StatelessWidget {
  const CallMoreTile({required this.count, required this.onTap, super.key});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg.r);
    return Material(
      color: AppPalette.primaryLighter,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '+$count',
                style: AppTextStyles.headlineMedium.copyWith(color: AppPalette.primaryMid),
              ),
              Text('others', style: AppTextStyles.bodySmall.copyWith(color: AppPalette.tagTextMid)),
            ],
          ),
        ),
      ),
    );
  }
}
