import 'package:get/get.dart';
import '../views/onboarding/splash_screen.dart';
import '../views/onboarding/landing_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/signup_screen.dart';
import '../views/auth/forgot_password_screen.dart';
import '../views/otp/otp_verification_screen.dart';
import '../views/auth/set_new_password_screen.dart';
import '../views/profile/create_profile_screen.dart';
import '../views/home/home_screen.dart';
import '../views/chat/chat_screen.dart';
import '../views/settings/settings_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String landing = '/landing';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String setNewPassword = '/set-new-password';
  static const String createProfile = '/create-profile';
  static const String home = '/home';
  static const String chat = '/chat';
  static const String settings = '/settings';
  
  static final routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: landing,
      page: () => const LandingScreen(),
    ),
    GetPage(
      name: login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: signup,
      page: () => const SignUpScreen(),
    ),
    GetPage(
      name: forgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: otpVerification,
      page: () => const OtpVerificationScreen(),
    ),
    GetPage(
      name: setNewPassword,
      page: () => const SetNewPasswordScreen(),
    ),
    GetPage(
      name: createProfile,
      page: () => const CreateProfileScreen(),
    ),
    GetPage(
      name: home,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: chat,
      page: () => const ChatScreen(),
    ),
    GetPage(
      name: settings,
      page: () =>  SettingsScreen(),
    ),
  ];
} 