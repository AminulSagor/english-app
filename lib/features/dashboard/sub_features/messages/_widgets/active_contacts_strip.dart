import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';

/// "ACTIVE NOW" row of ringed avatars.
class ActiveContactsStrip extends StatelessWidget {
  const ActiveContactsStrip({required this.contacts, required this.onTap, super.key});

  final List<MemberModel> contacts;
  final ValueChanged<MemberModel> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
          child: Row(
            children: [
              Text('ACTIVE NOW', style: AppTextStyles.labelCaps),
              const Spacer(),
              Container(
                width: 8.r,
                height: 8.r,
                decoration: const BoxDecoration(
                  color: AppPalette.primaryMid,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.sm.h),
        SizedBox(
          height: 96.r,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
            itemCount: contacts.length,
            separatorBuilder: (_, _) => SizedBox(width: AppSpacing.md.r),
            itemBuilder: (_, index) {
              final contact = contacts[index];
              return GestureDetector(
                onTap: () => onTap(contact),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(3.r),
                          decoration: const BoxDecoration(
                            gradient: AppPalette.storyRingGradient,
                            shape: BoxShape.circle,
                          ),
                          child: AppAvatar(
                            image: contact.avatar,
                            size: 56,
                            ringColor: AppPalette.surface,
                            ringWidth: 2,
                          ),
                        ),
                        if (contact.isOnline)
                          Positioned(
                            right: 2.r,
                            bottom: 2.r,
                            child: Container(
                              width: 14.r,
                              height: 14.r,
                              decoration: BoxDecoration(
                                color: AppPalette.primaryMid,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppPalette.surface, width: 2),
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.xxs.h),
                    Text(contact.name, style: AppTextStyles.bodyTiny),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
