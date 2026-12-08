import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/features/notifications/models/notification_model.dart';

/// Dummy notifications matching the Figma content, dated relative to [now].
abstract final class NotificationMockData {
  static List<NotificationModel> build(DateTime now) {
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    return [
      NotificationModel(
        id: 'n_1',
        type: NotificationType.roomInvite,
        createdAt: now.subtract(const Duration(minutes: 2)),
        actorName: 'Arif',
        actorAvatar: MockImages.arif,
        roomId: 'room_1',
        roomName: "Akatsuki's World",
      ),
      NotificationModel(
        id: 'n_2',
        type: NotificationType.directMessage,
        createdAt: now.subtract(const Duration(minutes: 15)),
        actorName: 'Sarah',
        actorAvatar: MockImages.sarah,
      ),
      NotificationModel(
        id: 'n_3',
        type: NotificationType.requestApproved,
        createdAt: yesterday.add(const Duration(hours: 16, minutes: 20)),
        roomId: 'room_5',
        roomName: 'Spanish Mastery',
      ),
      NotificationModel(
        id: 'n_4',
        type: NotificationType.communityUpdate,
        createdAt: yesterday.add(const Duration(hours: 9)),
        roomId: 'room_2',
        roomName: 'English Practice',
        count: 12,
      ),
      NotificationModel(
        id: 'n_5',
        type: NotificationType.tip,
        createdAt: now.subtract(const Duration(days: 3)),
        message: 'New language tips are available for your daily streak.',
        isRead: true,
      ),
    ];
  }
}
