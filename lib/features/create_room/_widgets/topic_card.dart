import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/create_room/models/room_topic.dart';

/// Icon for each popular topic.
extension RoomTopicIcon on RoomTopic {
  IconData get icon => switch (this) {
    RoomTopic.traveling => Icons.explore_outlined,
    RoomTopic.movies => Icons.movie_outlined,
    RoomTopic.food => Icons.restaurant_rounded,
    RoomTopic.business => Icons.work_outline_rounded,
    RoomTopic.music => Icons.music_note_rounded,
    RoomTopic.history => Icons.history_edu_rounded,
  };
}

/// White square card with an icon circle and the topic name.
class TopicCard extends StatelessWidget {
  const TopicCard({required this.topic, required this.isSelected, required this.onTap, super.key});

  final RoomTopic topic;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg.r);
    return Material(
      color: isSelected ? AppPalette.navActiveBackground : AppPalette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: isSelected
            ? const BorderSide(color: AppPalette.primaryMid, width: 1.5)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: isSelected ? AppPalette.primaryMid : AppPalette.navActiveBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  topic.icon,
                  size: 22.r,
                  color: isSelected ? AppPalette.onPrimary : AppPalette.primaryMid,
                ),
              ),
              Text(topic.label, style: AppTextStyles.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
