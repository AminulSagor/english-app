import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/presence_avatar.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';

/// Partner card with a "Say Hi!" button.
class PartnerCard extends StatelessWidget {
  const PartnerCard({required this.partner, required this.onSayHi, super.key});

  final PartnerModel partner;
  final VoidCallback onSayHi;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.feedShadow, blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              PresenceAvatar(image: partner.avatar, isOnline: partner.isOnline, size: 52),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            partner.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.titleMedium,
                          ),
                        ),
                        if (partner.countryCode.isNotEmpty) ...[
                          SizedBox(width: AppSpacing.xs.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                            decoration: BoxDecoration(
                              color: AppPalette.navActiveBackground,
                              borderRadius: BorderRadius.circular(AppRadius.xs.r),
                            ),
                            child: Text(
                              partner.countryCode,
                              style: AppTextStyles.caption.copyWith(color: AppPalette.primaryMid),
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'Perfect Match: Speaks ${partner.languages.join(', ')}',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md.h),
          CustomButton(
            label: 'Say Hi!',
            size: CustomButtonSize.small,
            onPressed: onSayHi,
            trailing: Icon(Icons.waving_hand_rounded, size: 16.r, color: AppPalette.onPrimary),
          ),
        ],
      ),
    );
  }
}
