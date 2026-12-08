import 'package:intl/intl.dart';

/// Date and time display helpers.
abstract final class DateFormatter {
  static final DateFormat _date = DateFormat('d MMM yyyy');
  static final DateFormat _time = DateFormat('h:mm a');
  static final DateFormat _dateTime = DateFormat('d MMM yyyy, h:mm a');

  /// 8 Dec 2026
  static String date(DateTime value) => _date.format(value.toLocal());

  /// 3:45 PM
  static String time(DateTime value) => _time.format(value.toLocal());

  /// 8 Dec 2026, 3:45 PM
  static String dateTime(DateTime value) => _dateTime.format(value.toLocal());

  /// "Just now", "5m ago", "3h ago", "Yesterday", "4d ago", or a date.
  static String relative(DateTime value, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(value);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return date(value);
  }

  /// "2m ago" today, "Yesterday, 4:20 PM", then "3 days ago" / a date.
  static String activity(DateTime value, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final days = dayDifference(value, now: current);
    if (days == 0) return relative(value, now: current);
    if (days == 1) return 'Yesterday, ${time(value)}';
    if (days < 7) return '$days days ago';
    return date(value);
  }

  /// Calendar days between [value] and today (0 = today, 1 = yesterday).
  static int dayDifference(DateTime value, {DateTime? now}) {
    final current = (now ?? DateTime.now()).toLocal();
    final local = value.toLocal();
    final today = DateTime(current.year, current.month, current.day);
    final day = DateTime(local.year, local.month, local.day);
    return today.difference(day).inDays;
  }

  /// "Active now" or "Last seen 12m ago" for people lists.
  static String presence({required bool isOnline, DateTime? lastSeen, DateTime? now}) {
    if (isOnline) return 'Active now';
    if (lastSeen == null) return 'Offline';
    return 'Last seen ${relative(lastSeen, now: now)}';
  }

  /// 05:07 — for call timers and durations.
  static String duration(Duration value) {
    final hours = value.inHours;
    final minutes = value.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = value.inSeconds.remainder(60).toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }
}
