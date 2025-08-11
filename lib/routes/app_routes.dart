import 'package:get/get.dart';
import '../views/onboarding/splash_screen.dart';
import '../views/onboarding/landing_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/signup_screen.dart';
import '../views/auth/forgot_password_screen.dart';
import '../views/otp/otp_verification_screen.dart';
import '../views/auth/set_new_password_screen.dart';
import '../views/auth/change_password_screen.dart';
import '../views/profile/create_profile_screen.dart';
import '../views/home/home_screen.dart';
import '../views/chat/chat_screen.dart';
import '../views/chat/chat_detail_screen.dart';
import '../views/settings/settings_screen.dart';
import '../views/home/progress_detail_screen.dart';
import '../views/home/activity_heatmap_screen.dart';
import '../views/home/monthly_stats_screen.dart';
import '../views/home/activities_history_screen.dart';
import '../views/home/learning_sessions_screen.dart';
import '../views/home/daily_input_screen.dart';
import '../views/home/meal_tracking_screen.dart';
import '../views/home/workout_tracking_screen.dart';
import '../views/home/water_sleep_tracking_screen.dart';
import '../views/home/activity_location_screen.dart';
import '../views/home/body_measurements_screen.dart';
import '../views/home/mindfulness_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String landing = '/landing';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String setNewPassword = '/set-new-password';
  static const String changePassword = '/change-password';
  static const String createProfile = '/create-profile';
  static const String home = '/home';
  static const String chat = '/chat';
  static const String chatDetail = '/chat-detail';
  static const String settings = '/settings';
  static const String progressDetail = '/progress-detail';
  static const String activityHeatmap = '/activity-heatmap';
  static const String monthlyStats = '/monthly-stats';
  static const String activitiesHistory = '/activities-history';
  static const String learningSessions = '/learning-sessions';
  static const String dailyInput = '/daily-input';
  static const String mealTracking = '/meal-tracking';
  static const String workoutTracking = '/workout-tracking';
  static const String waterSleepTracking = '/water-sleep-tracking';
  static const String activityLocation = '/activity-location';
  static const String bodyMeasurements = '/body-measurements';
  static const String mindfulness = '/mindfulness';
  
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
      name: changePassword,
      page: () => const ChangePasswordScreen(),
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
      name: chatDetail,
      page: () => ChatDetailScreen(
        chatId: Get.parameters['chatId'] ?? '',
        chatTitle: Get.parameters['chatTitle'] ?? 'Chat',
      ),
    ),
    GetPage(
      name: settings,
      page: () =>  const SettingsScreen(),
    ),
    GetPage(
      name: progressDetail,
      page: () => const ProgressDetailScreen(),
    ),
    GetPage(
      name: activityHeatmap,
      page: () => const ActivityHeatmapScreen(),
    ),
    GetPage(
      name: monthlyStats,
      page: () => const MonthlyStatsScreen(),
    ),
    GetPage(
      name: activitiesHistory,
      page: () => const ActivitiesHistoryScreen(),
    ),
    GetPage(
      name: learningSessions,
      page: () => const LearningSessionsScreen(),
    ),
    GetPage(
      name: dailyInput,
      page: () => const DailyInputScreen(),
    ),
    GetPage(
      name: mealTracking,
      page: () => const MealTrackingScreen(),
    ),
    GetPage(
      name: workoutTracking,
      page: () => const WorkoutTrackingScreen(),
    ),
    GetPage(
        name: waterSleepTracking,
        page: () => const WaterSleepTrackingScreen(),
      ),
    GetPage(
        name: activityLocation,
        page: () => const ActivityLocationScreen(),
      ),
    GetPage(
        name: bodyMeasurements,
        page: () => const BodyMeasurementsScreen(),
      ),
    GetPage(
        name: mindfulness,
        page: () => const MindfulnessScreen(),
      ),
  ];
} 