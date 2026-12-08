import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';
import 'package:vanglish/core/widgets/presence_avatar.dart';

/// Back button beside a white pill with the person and call buttons.
class DirectChatHeader extends StatelessWidget {
  const DirectChatHeader({
    required this.peer,
    required this.onCall,
    required this.onVideo,
    super.key,
  });

  final MemberModel peer;
  final VoidCallback onCall;
  final VoidCallback onVideo;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(AppSpacing.xs.w, AppSpacing.md.h, AppSpacing.md.w, 0),
        child: Row(
          children: [
            const AppBackButton(),
            SizedBox(width: AppSpacing.xxs.w),
            Expanded(
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.sm.w,
                  AppSpacing.sm.h,
                  AppSpacing.xs.w,
                  AppSpacing.sm.h,
                ),
                decoration: BoxDecoration(
                  color: AppPalette.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg.r),
                  boxShadow: const [
                    BoxShadow(color: AppPalette.cardShadow, blurRadius: 30, offset: Offset(0, 12)),
                  ],
                ),
                child: Row(
                  children: [
                    PresenceAvatar(image: peer.avatar, isOnline: peer.isOnline, size: 40),
                    SizedBox(width: AppSpacing.sm.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            peer.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.titleSmall.copyWith(color: AppPalette.primaryMid),
                          ),
                          Text(
                            peer.isOnline ? 'Active now' : 'Offline',
                            style: AppTextStyles.bodyTiny,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onCall,
                      tooltip: 'Voice call',
                      icon: Icon(Icons.call_outlined, size: 20.r, color: AppPalette.primaryMid),
                    ),
                    IconButton(
                      onPressed: onVideo,
                      tooltip: 'Video call',
                      icon: Icon(Icons.videocam_outlined, size: 22.r, color: AppPalette.primaryMid),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
