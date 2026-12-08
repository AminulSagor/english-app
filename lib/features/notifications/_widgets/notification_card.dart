import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/utils/date_formatter.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/features/notifications/_widgets/notification_actions.dart';
import 'package:vanglish/features/notifications/models/notification_model.dart';

/// One notification, styled by its [NotificationModel.type].
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    required this.item,
    required this.onJoin,
    required this.onDismiss,
    required this.onReply,
    super.key,
  });

  final NotificationModel item;
  final VoidCallback onJoin;
  final VoidCallback onDismiss;
  final VoidCallback onReply;

  @override
  Widget build(BuildContext context) {
    final isTip = item.type == NotificationType.tip;
    final timeLabel = DateFormatter.activity(item.createdAt);

    final content = Row(
      crossAxisAlignment: _hasActions ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        _leading,
        SizedBox(width: AppSpacing.md.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(_message, style: isTip ? _tipStyle : _bodyStyle),
              SizedBox(height: AppSpacing.xxs.h),
              Text(
                isTip ? timeLabel.toUpperCase() : timeLabel,
                style: isTip
                    ? AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, letterSpacing: 1)
                    : AppTextStyles.bodySmall,
              ),
              ..._actions,
            ],
          ),
        ),
      ],
    );

    return Opacity(
      opacity: isTip ? 0.6 : 1,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all((_isGlass ? 25 : 24).r),
        decoration: _decoration,
        child: content,
      ),
    );
  }

  bool get _isGlass =>
      item.type == NotificationType.roomInvite ||
      item.type == NotificationType.directMessage ||
      item.type == NotificationType.communityUpdate;

  bool get _hasActions =>
      item.type == NotificationType.roomInvite || item.type == NotificationType.directMessage;

  TextStyle get _bodyStyle =>
      AppTextStyles.bodyLargeRelaxed.copyWith(color: AppPalette.textPrimary);

  TextStyle get _tipStyle => AppTextStyles.bodyMedium.copyWith(color: AppPalette.textPrimary);

  static const TextStyle _bold = TextStyle(fontWeight: FontWeight.w700);
  static const TextStyle _highlight = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppPalette.primaryMid,
  );

  TextSpan get _message => switch (item.type) {
    NotificationType.roomInvite => TextSpan(
      children: [
        TextSpan(text: item.actorName, style: _bold),
        const TextSpan(text: ' invited you to join\n'),
        TextSpan(text: '"${item.roomName}"', style: _highlight),
      ],
    ),
    NotificationType.directMessage => TextSpan(
      children: [
        TextSpan(text: item.actorName, style: _bold),
        const TextSpan(text: ' sent you a direct message'),
      ],
    ),
    NotificationType.requestApproved => TextSpan(
      children: [
        const TextSpan(text: 'Your request to join '),
        TextSpan(text: '"${item.roomName}"', style: _highlight),
        const TextSpan(text: ' was approved!'),
      ],
    ),
    NotificationType.communityUpdate => TextSpan(
      children: [
        TextSpan(text: '${item.count} new members', style: _bold),
        const TextSpan(text: ' joined the '),
        TextSpan(text: item.roomName, style: _highlight),
        const TextSpan(text: ' room.'),
      ],
    ),
    NotificationType.tip => TextSpan(text: item.message),
  };

  List<Widget> get _actions => switch (item.type) {
    NotificationType.roomInvite => [
      SizedBox(height: AppSpacing.sm.h),
      Row(
        children: [
          NotificationActionButton(label: 'Join', primary: true, onTap: onJoin),
          SizedBox(width: AppSpacing.sm.w),
          NotificationActionButton(label: 'Dismiss', onTap: onDismiss),
        ],
      ),
    ],
    NotificationType.directMessage => [
      SizedBox(height: AppSpacing.sm.h),
      NotificationActionButton(
        label: 'Reply',
        icon: AppIcons.reply,
        labelColor: AppPalette.primaryMid,
        onTap: onReply,
      ),
    ],
    _ => const [],
  };

  Widget get _leading => switch (item.type) {
    NotificationType.roomInvite ||
    NotificationType.directMessage => AppAvatar(image: item.actorAvatar, size: 56),
    NotificationType.requestApproved => const _IconBadge(
      color: AppPalette.primaryLight,
      icon: AppIcons.checkCircle,
      width: 20,
      height: 20,
    ),
    NotificationType.communityUpdate => _IconBadge(
      color: AppPalette.coral.withValues(alpha: 0.3),
      icon: AppIcons.group,
      width: 22,
      height: 16,
    ),
    NotificationType.tip => const _IconBadge(
      color: AppPalette.surfaceDim,
      icon: AppIcons.bellOutline,
      width: 16,
      height: 20,
    ),
  };

  BoxDecoration get _decoration {
    final radius = BorderRadius.circular(AppRadius.card.r);
    return switch (item.type) {
      NotificationType.roomInvite || NotificationType.directMessage => BoxDecoration(
        color: AppPalette.glass,
        borderRadius: radius,
        border: Border.all(color: AppPalette.surface.withValues(alpha: 0.4)),
        boxShadow: const [
          BoxShadow(color: AppPalette.feedShadow, offset: Offset(0, 20), blurRadius: 50),
        ],
      ),
      NotificationType.communityUpdate => BoxDecoration(
        gradient: AppPalette.softVioletGradient,
        borderRadius: radius,
        border: Border.all(color: AppPalette.primaryMid.withValues(alpha: 0.1)),
      ),
      NotificationType.requestApproved => BoxDecoration(
        color: AppPalette.surfaceContainer.withValues(alpha: 0.5),
        borderRadius: radius,
      ),
      NotificationType.tip => BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: radius,
      ),
    };
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.color,
    required this.icon,
    required this.width,
    required this.height,
  });

  final Color color;
  final String icon;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56.r,
      height: 56.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: AppSvgIcon(icon, width: width, height: height),
    );
  }
}
