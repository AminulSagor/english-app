import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/utils/date_formatter.dart';
import 'package:vanglish/features/notifications/models/notification_group_model.dart';
import 'package:vanglish/features/notifications/models/notification_model.dart';
import 'package:vanglish/features/notifications/services/notification_service.dart';

/// Notification panel: loads, groups by day, and handles card actions.
class NotificationController extends GetxController {
  NotificationController(this._service);

  final NotificationService _service;

  final isLoading = false.obs;
  final isSubmitting = false.obs;
  final notifications = <NotificationModel>[].obs;

  bool get hasUnread => notifications.any((item) => !item.isRead);

  /// "Today", "Yesterday", "Last Week", then "Earlier"; empty groups are skipped.
  List<NotificationGroupModel> get groups {
    final now = DateTime.now();
    final buckets = <String, List<NotificationModel>>{
      'Today': [],
      'Yesterday': [],
      'Last Week': [],
      'Earlier': [],
    };
    for (final item in notifications) {
      final days = DateFormatter.dayDifference(item.createdAt, now: now);
      final key = switch (days) {
        <= 0 => 'Today',
        1 => 'Yesterday',
        < 7 => 'Last Week',
        _ => 'Earlier',
      };
      buckets[key]!.add(item);
    }
    return [
      for (final entry in buckets.entries)
        if (entry.value.isNotEmpty) NotificationGroupModel(title: entry.key, items: entry.value),
    ];
  }

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getNotifications);
      if (result.isSuccess) notifications.assignAll(result.data ?? []);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAllRead() async {
    if (isSubmitting.value || !hasUnread) return;
    isSubmitting.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.markAllRead);
      if (!result.isSuccess) return;
      notifications.assignAll(notifications.map((item) => item.copyWith(isRead: true)));
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> dismiss(NotificationModel item) async {
    final index = notifications.indexOf(item);
    if (index < 0) return;
    notifications.removeAt(index);
    final result = await ApiErrorHandler.call(() => _service.dismiss(item.id));
    // Put it back if the server refused.
    if (!result.isSuccess) notifications.insert(index, item);
  }

  // Room and message screens are built in later steps.
  void join(NotificationModel item) =>
      AppSnackbar.info('Joining "${item.roomName ?? 'room'}" is coming soon.');

  void reply(NotificationModel item) =>
      AppSnackbar.info('Messages with ${item.actorName ?? 'this user'} are coming soon.');
}
