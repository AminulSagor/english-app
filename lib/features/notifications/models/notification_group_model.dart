import 'package:vanglish/features/notifications/models/notification_model.dart';

/// Notifications under one date heading ("Today", "Yesterday", ...).
class NotificationGroupModel {
  const NotificationGroupModel({required this.title, required this.items});

  final String title;
  final List<NotificationModel> items;
}
