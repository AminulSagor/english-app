/// API paths, relative to the base URL from `.env`.
/// Add feature endpoints here as features are built.
abstract final class ApiEndpoints {
  // Auth
  static const String login = '/auth/login';
  static const String socialLogin = '/auth/social';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';

  // Rooms
  static const String liveRooms = '/rooms/live';
  static const String myRooms = '/rooms/mine';
  static const String rooms = '/rooms';
  static const String roomLanguages = '/rooms/languages';
  static String roomJoin(String id) => '/rooms/$id/join';
  static String roomDetails(String id) => '/rooms/$id';
  static String roomMessages(String id) => '/rooms/$id/messages';
  static String roomMembers(String id) => '/rooms/$id/members';
  static String roomJoinRequests(String id) => '/rooms/$id/requests';
  static String roomJoinRequest(String roomId, String requestId) =>
      '/rooms/$roomId/requests/$requestId';
  static String roomLeave(String id) => '/rooms/$id/leave';
  static String roomCall(String id) => '/rooms/$id/call';
  static String roomCallLeave(String id) => '/rooms/$id/call/leave';
  static String roomCallMuteAll(String id) => '/rooms/$id/call/mute-all';

  // Reports
  static const String reports = '/reports';

  // Home
  static const String homeFeed = '/home/feed';

  // Notifications
  static const String notifications = '/notifications';
  static const String notificationsReadAll = '/notifications/read-all';
  static String notificationDismiss(String id) => '/notifications/$id/dismiss';

  // Messages
  static const String inbox = '/conversations';
  static String conversationMessages(String peerId) => '/conversations/$peerId/messages';

  // Active people
  static const String activePeople = '/people/active';

  // Profile
  static const String profile = '/me';
  static const String profileLocation = '/me/location';
  static const String profileLanguages = '/me/languages';
  static const String profileLanguageOptions = '/languages';
  static const String changePassword = '/me/password';

  // Store
  static const String plans = '/store/plans';
  static const String purchases = '/store/purchases';
}
