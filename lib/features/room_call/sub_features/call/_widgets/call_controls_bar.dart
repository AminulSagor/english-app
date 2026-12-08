import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';

/// Floating bar: mic, camera, screen share, chat and a red leave pill.
class CallControlsBar extends StatelessWidget {
  const CallControlsBar({
    required this.isMicOn,
    required this.isVideoOn,
    required this.isSharingScreen,
    required this.isLeaving,
    required this.onMic,
    required this.onVideo,
    required this.onShare,
    required this.onChat,
    required this.onLeave,
    super.key,
  });

  final bool isMicOn;
  final bool isVideoOn;
  final bool isSharingScreen;
  final bool isLeaving;
  final VoidCallback onMic;
  final VoidCallback onVideo;
  final VoidCallback onShare;
  final VoidCallback onChat;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: AppSpacing.sm.h),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.navBar.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.navShadow, blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _RoundControl(
            icon: isMicOn ? Icons.mic_rounded : Icons.mic_off_rounded,
            tooltip: isMicOn ? 'Mute' : 'Unmute',
            onTap: onMic,
          ),
          _RoundControl(
            icon: isVideoOn ? Icons.videocam_rounded : Icons.videocam_off_rounded,
            tooltip: isVideoOn ? 'Turn off camera' : 'Turn on camera',
            onTap: onVideo,
          ),
          _RoundControl(
            icon: Icons.screen_share_rounded,
            tooltip: isSharingScreen ? 'Stop sharing' : 'Share screen',
            isActive: isSharingScreen,
            onTap: onShare,
          ),
          _RoundControl(icon: Icons.chat_bubble_rounded, tooltip: 'Open chat', onTap: onChat),
          Tooltip(
            message: 'Leave call',
            child: Material(
              color: AppPalette.live,
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: InkWell(
                onTap: isLeaving ? null : onLeave,
                borderRadius: BorderRadius.circular(AppRadius.full),
                child: SizedBox(
                  width: 64.r,
                  height: 48.r,
                  child: Icon(Icons.call_end_rounded, size: 24.r, color: AppPalette.onPrimary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundControl extends StatelessWidget {
  const _RoundControl({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: isActive ? AppPalette.primaryMid : AppPalette.surfaceHighest,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 48.r,
            height: 48.r,
            child: Icon(
              icon,
              size: 22.r,
              color: isActive ? AppPalette.onPrimary : AppPalette.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
