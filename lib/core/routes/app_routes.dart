/// Route names. Add each screen here as it is built.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String guestHome = '/guest';

  // Auth
  static const String login = '/login';
  static const String signup = '/signup';
  static const String signupOtp = '/signup/otp';
  static const String registrationSuccess = '/signup/success';
  static const String forgotPassword = '/forgot-password';
  static const String forgotPasswordOtp = '/forgot-password/otp';
  static const String setNewPassword = '/forgot-password/new';
  static const String passwordChanged = '/forgot-password/done';

  // Logged in
  static const String home = '/home';
  static const String notifications = '/notifications';

  // Rooms (pass a RoomModel as the argument)
  static const String roomChat = '/room/chat';
  static const String roomInfo = '/room/info';
  static const String roomMembers = '/room/members';
  static const String roomPendingMembers = '/room/pending';
  static const String roomCall = '/room/call';
  static const String callParticipants = '/room/call/participants';

  // Reports (pass a ReportArgsModel as the argument)
  static const String report = '/report';
  static const String reportDetails = '/report/details';
  static const String reportSuccess = '/report/success';

  // Create room
  static const String createRoom = '/room/create';

  /// Expects a [RoomModel] argument.
  static const String createRoomSuccess = '/room/create/success';

  // Messages

  /// Expects a [MemberModel] argument: the other person.
  static const String directChat = '/messages/chat';

  // Profile & settings
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String personalInfo = '/profile/personal';
  static const String interestedLanguages = '/profile/languages';
  static const String changePassword = '/profile/password';

  // Store
  static const String pricing = '/store/pricing';
}
