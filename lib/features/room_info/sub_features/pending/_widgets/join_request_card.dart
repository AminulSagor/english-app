import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/date_formatter.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/presence_avatar.dart';
import 'package:vanglish/features/room_info/models/join_request_model.dart';

/// One join request with Approve / Decline.
class JoinRequestCard extends StatelessWidget {
  const JoinRequestCard({
    required this.request,
    required this.isProcessing,
    required this.onApprove,
    required this.onDecline,
    required this.onInfo,
    super.key,
  });

  final JoinRequestModel request;
  final bool isProcessing;
  final VoidCallback onApprove;
  final VoidCallback onDecline;
  final VoidCallback onInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              PresenceAvatar(image: request.avatar, isOnline: false, showOffline: false),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(request.name, style: AppTextStyles.titleMedium),
                    Text(
                      'Requested ${DateFormatter.relative(request.requestedAt)}',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onInfo,
                tooltip: 'Request details',
                icon: Icon(Icons.info_outline, size: 22.r, color: AppPalette.textHint),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md.h),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  label: 'Approve',
                  size: CustomButtonSize.small,
                  isLoading: isProcessing,
                  onPressed: isProcessing ? null : onApprove,
                ),
              ),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: CustomButton(
                  label: 'Decline',
                  size: CustomButtonSize.small,
                  variant: CustomButtonVariant.secondary,
                  onPressed: isProcessing ? null : onDecline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
