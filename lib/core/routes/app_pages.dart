import 'package:get/get.dart';

import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/auth/controllers/otp_binding.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/controllers/forgot_password_bindings.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/views/forgot_password_otp_view.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/views/forgot_password_view.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/views/password_changed_view.dart';
import 'package:vanglish/features/auth/sub_features/forgot_password/views/set_new_password_view.dart';
import 'package:vanglish/features/auth/sub_features/login/controllers/login_binding.dart';
import 'package:vanglish/features/auth/sub_features/login/views/login_view.dart';
import 'package:vanglish/features/auth/sub_features/signup/controllers/registration_success_controller.dart';
import 'package:vanglish/features/auth/sub_features/signup/controllers/signup_binding.dart';
import 'package:vanglish/features/auth/sub_features/signup/views/registration_success_view.dart';
import 'package:vanglish/features/auth/sub_features/signup/views/signup_otp_view.dart';
import 'package:vanglish/features/auth/sub_features/signup/views/signup_view.dart';
import 'package:vanglish/features/create_room/controllers/create_room_binding.dart';
import 'package:vanglish/features/create_room/controllers/create_room_success_binding.dart';
import 'package:vanglish/features/create_room/views/create_room_success_view.dart';
import 'package:vanglish/features/create_room/views/create_room_view.dart';
import 'package:vanglish/features/dashboard/controllers/dashboard_binding.dart';
import 'package:vanglish/features/dashboard/views/dashboard_view.dart';
import 'package:vanglish/features/direct_chat/controllers/direct_chat_binding.dart';
import 'package:vanglish/features/direct_chat/views/direct_chat_view.dart';
import 'package:vanglish/features/profile/sub_features/edit/controllers/edit_profile_binding.dart';
import 'package:vanglish/features/profile/sub_features/edit/views/edit_profile_view.dart';
import 'package:vanglish/features/profile/sub_features/languages/controllers/interested_languages_binding.dart';
import 'package:vanglish/features/profile/sub_features/languages/views/interested_languages_view.dart';
import 'package:vanglish/features/profile/sub_features/overview/controllers/profile_binding.dart';
import 'package:vanglish/features/profile/sub_features/overview/views/profile_view.dart';
import 'package:vanglish/features/profile/sub_features/password/controllers/change_password_binding.dart';
import 'package:vanglish/features/profile/sub_features/password/views/change_password_view.dart';
import 'package:vanglish/features/profile/sub_features/personal_info/controllers/personal_info_binding.dart';
import 'package:vanglish/features/profile/sub_features/personal_info/views/personal_info_view.dart';
import 'package:vanglish/features/store/controllers/pricing_binding.dart';
import 'package:vanglish/features/store/views/pricing_view.dart';
import 'package:vanglish/features/guest/controllers/guest_home_binding.dart';
import 'package:vanglish/features/guest/views/guest_home_view.dart';
import 'package:vanglish/features/notifications/controllers/notification_binding.dart';
import 'package:vanglish/features/notifications/views/notifications_view.dart';
import 'package:vanglish/features/onboarding/controllers/onboarding_binding.dart';
import 'package:vanglish/features/room_chat/controllers/room_chat_binding.dart';
import 'package:vanglish/features/room_chat/views/room_chat_view.dart';
import 'package:vanglish/features/room_info/sub_features/details/controllers/room_details_binding.dart';
import 'package:vanglish/features/room_info/sub_features/details/views/room_details_view.dart';
import 'package:vanglish/features/room_info/sub_features/members/controllers/room_members_binding.dart';
import 'package:vanglish/features/room_info/sub_features/members/views/room_members_view.dart';
import 'package:vanglish/features/room_info/sub_features/pending/controllers/pending_members_binding.dart';
import 'package:vanglish/features/room_info/sub_features/pending/views/pending_members_view.dart';
import 'package:vanglish/features/onboarding/views/onboarding_view.dart';
import 'package:vanglish/features/room_call/sub_features/call/controllers/room_call_binding.dart';
import 'package:vanglish/features/room_call/sub_features/call/views/room_call_view.dart';
import 'package:vanglish/features/room_call/sub_features/participants/controllers/call_participants_binding.dart';
import 'package:vanglish/features/room_call/sub_features/participants/views/call_participants_view.dart';
import 'package:vanglish/features/report/sub_features/details/controllers/report_details_binding.dart';
import 'package:vanglish/features/report/sub_features/details/views/report_details_view.dart';
import 'package:vanglish/features/report/sub_features/success/controllers/report_success_binding.dart';
import 'package:vanglish/features/report/sub_features/success/views/report_success_view.dart';
import 'package:vanglish/features/report/sub_features/type/controllers/report_type_binding.dart';
import 'package:vanglish/features/report/sub_features/type/views/report_type_view.dart';
import 'package:vanglish/features/splash/controllers/splash_binding.dart';
import 'package:vanglish/features/splash/views/splash_view.dart';

/// GetX page registry. Each feature adds its GetPage (with binding) here.
abstract final class AppPages {
  static const String initial = AppRoutes.splash;

  static final GetPage<dynamic> unknown = GetPage(
    name: AppRoutes.splash,
    page: () => const SplashView(),
    binding: SplashBinding(),
  );

  static final List<GetPage<dynamic>> pages = [
    unknown,
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.guestHome,
      page: () => const GuestHomeView(),
      binding: GuestHomeBinding(),
    ),

    // Auth – login
    GetPage(name: AppRoutes.login, page: () => const LoginView(), binding: LoginBinding()),

    // Auth – sign up
    GetPage(name: AppRoutes.signup, page: () => const SignupView(), binding: SignupBinding()),
    GetPage(name: AppRoutes.signupOtp, page: () => const SignupOtpView(), binding: OtpBinding()),
    GetPage(
      name: AppRoutes.registrationSuccess,
      page: () => const RegistrationSuccessView(),
      binding: BindingsBuilder.put(RegistrationSuccessController.new),
    ),

    // Auth – forgot password
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPasswordOtp,
      page: () => const ForgotPasswordOtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: AppRoutes.setNewPassword,
      page: () => const SetNewPasswordView(),
      binding: SetNewPasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.passwordChanged,
      page: () => const PasswordChangedView(),
      binding: ForgotPasswordBinding(),
    ),

    // Logged in
    GetPage(name: AppRoutes.home, page: () => const DashboardView(), binding: DashboardBinding()),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsView(),
      binding: NotificationBinding(),
    ),

    // Rooms
    GetPage(name: AppRoutes.roomChat, page: () => const RoomChatView(), binding: RoomChatBinding()),
    GetPage(
      name: AppRoutes.roomInfo,
      page: () => const RoomDetailsView(),
      binding: RoomDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.roomMembers,
      page: () => const RoomMembersView(),
      binding: RoomMembersBinding(),
    ),
    GetPage(
      name: AppRoutes.roomPendingMembers,
      page: () => const PendingMembersView(),
      binding: PendingMembersBinding(),
    ),
    GetPage(
      name: AppRoutes.report,
      page: () => const ReportTypeView(),
      binding: ReportTypeBinding(),
    ),
    GetPage(
      name: AppRoutes.reportDetails,
      page: () => const ReportDetailsView(),
      binding: ReportDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.reportSuccess,
      page: () => const ReportSuccessView(),
      binding: ReportSuccessBinding(),
    ),
    GetPage(name: AppRoutes.roomCall, page: () => const RoomCallView(), binding: RoomCallBinding()),
    GetPage(
      name: AppRoutes.callParticipants,
      page: () => const CallParticipantsView(),
      binding: CallParticipantsBinding(),
    ),
    GetPage(
      name: AppRoutes.createRoom,
      page: () => const CreateRoomView(),
      binding: CreateRoomBinding(),
    ),
    GetPage(
      name: AppRoutes.createRoomSuccess,
      page: () => const CreateRoomSuccessView(),
      binding: CreateRoomSuccessBinding(),
    ),
    // Messages
    GetPage(
      name: AppRoutes.directChat,
      page: () => const DirectChatView(),
      binding: DirectChatBinding(),
    ),

    // Profile & settings
    GetPage(name: AppRoutes.profile, page: () => const ProfileView(), binding: ProfileBinding()),
    GetPage(
      name: AppRoutes.editProfile,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.personalInfo,
      page: () => const PersonalInfoView(),
      binding: PersonalInfoBinding(),
    ),
    GetPage(
      name: AppRoutes.interestedLanguages,
      page: () => const InterestedLanguagesView(),
      binding: InterestedLanguagesBinding(),
    ),
    GetPage(
      name: AppRoutes.changePassword,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),

    // Store
    GetPage(name: AppRoutes.pricing, page: () => const PricingView(), binding: PricingBinding()),
  ];
}
