import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Bottom sheet with call-wide actions.
class CallOptionsSheet extends StatelessWidget {
  const CallOptionsSheet({
    required this.isVideoOn,
    required this.isSharingScreen,
    required this.participantCount,
    required this.onMuteAll,
    required this.onToggleVideo,
    required this.onToggleShare,
    required this.onRoomInfo,
    required this.onParticipants,
    super.key,
  });

  final bool isVideoOn;
  final bool isSharingScreen;
  final int participantCount;
  final VoidCallback onMuteAll;
  final VoidCallback onToggleVideo;
  final VoidCallback onToggleShare;
  final VoidCallback onRoomInfo;
  final VoidCallback onParticipants;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card.r)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg.w,
            AppSpacing.sm.h,
            AppSpacing.lg.w,
            AppSpacing.lg.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 48.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: AppPalette.indicatorInactive,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.lg.h),
              Text('Call Options', style: AppTextStyles.titleLarge),
              SizedBox(height: AppSpacing.md.h),
              _OptionRow(icon: Icons.mic_off_rounded, label: 'Mute All', onTap: onMuteAll),
              _OptionRow(
                icon: isVideoOn ? Icons.videocam_off_rounded : Icons.videocam_rounded,
                label: isVideoOn ? 'Turn Off Video' : 'Turn On Video',
                onTap: onToggleVideo,
              ),
              _OptionRow(
                icon: isSharingScreen
                    ? Icons.stop_screen_share_rounded
                    : Icons.screen_share_rounded,
                label: isSharingScreen ? 'Stop Sharing' : 'Share Screen',
                onTap: onToggleShare,
              ),
              _OptionRow(icon: Icons.info_outline_rounded, label: 'Room Info', onTap: onRoomInfo),
              _OptionRow(
                icon: Icons.group_rounded,
                label: 'Participants',
                badge: '$participantCount',
                onTap: onParticipants,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({required this.icon, required this.label, required this.onTap, this.badge});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg.r);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
      child: Material(
        color: AppPalette.surfaceContainer,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.sm.r),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: const BoxDecoration(
                    color: AppPalette.surface,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20.r, color: AppPalette.primaryMid),
                ),
                SizedBox(width: AppSpacing.md.w),
                Expanded(child: Text(label, style: AppTextStyles.titleSmall)),
                if (badge != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      gradient: AppPalette.primaryGradient,
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Text(
                      badge!,
                      style: AppTextStyles.labelTiny.copyWith(color: AppPalette.onPrimary),
                    ),
                  ),
                SizedBox(width: AppSpacing.xs.w),
                Icon(Icons.chevron_right_rounded, size: 20.r, color: AppPalette.textHint),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
