import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Grey card with the "Make Room Private" switch.
class PrivateRoomCard extends StatelessWidget {
  const PrivateRoomCard({required this.isPrivate, required this.onChanged, super.key});

  final bool isPrivate;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final body = AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary);
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: AppPalette.surfaceHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.card.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lock_outline_rounded, size: 20.r, color: AppPalette.primaryMid),
              SizedBox(width: AppSpacing.xs.w),
              Expanded(child: Text('Make Room Private', style: AppTextStyles.titleLarge)),
              Switch(
                value: isPrivate,
                onChanged: onChanged,
                activeThumbColor: AppPalette.onPrimary,
                activeTrackColor: AppPalette.primaryMid,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xs.h),
          Text.rich(
            TextSpan(
              style: body,
              children: [
                const TextSpan(text: 'Private rooms require host approval for new members. '),
                TextSpan(
                  text: 'Public rooms',
                  style: body.copyWith(color: AppPalette.textPrimary, fontWeight: FontWeight.w700),
                ),
                const TextSpan(
                  text: ' allow anyone to join instantly and appear in the global discovery feed.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
