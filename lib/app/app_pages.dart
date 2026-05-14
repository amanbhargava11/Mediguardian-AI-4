import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../features/ai_chat/presentation/screens/ai_chat_screen.dart';
import '../features/auth/presentation/screens/forgot_password_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/otp_screen.dart';
import '../features/auth/presentation/screens/signup_screen.dart';
import '../features/diet/presentation/screens/diet_dashboard.dart';
import 'package:mediguardian_ai/features/doctor/presentation/screens/doctor_dashboard.dart';
import '../features/home/presentation/screen/home_screen.dart';
import '../features/medication/presentation/screens/medication_schedule_screen.dart';
import '../features/notifications/presentation/screens/notifications_screen.dart';
import '../features/onboarding/presentation/screens/onboarding_screen_1.dart';
import '../features/onboarding/presentation/screens/onboarding_screen_2.dart';
import '../features/onboarding/presentation/screens/onboarding_screen_3.dart';
import '../features/onboarding/presentation/screens/permissions_screen.dart';
import '../features/patient/presentation/screens/patient_dashboard.dart';
import '../features/reports/presentation/screens/reports_screen.dart';
import '../features/scanner/presentation/screens/medicine_scanner_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/splash/presentation/screens/splash_screen.dart';
import '../features/telemedicine/presentation/screens/doctors_list_screen.dart';
import '../features/water_tracker/presentation/screens/water_tracker_screen.dart';
import '../features/yoga/presentation/screens/yoga_dashboard.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = [
    // ✅ SPLASH SCREEN (Har baar open hone par)
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      transition: Transition.fadeIn,
    ),

    // ✅ ONBOARDING SCREENS (Sirf pehli baar)
    GetPage(
      name: AppRoutes.onboarding1,
      page: () => const OnboardingScreen1(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.onboarding2,
      page: () => const OnboardingScreen2(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.onboarding3,
      page: () => const OnboardingScreen3(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.permissions,
      page: () => const PermissionsScreen(),
      transition: Transition.rightToLeft,
    ),

    // ✅ AUTH SCREENS
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordScreen(),
      transition: Transition.downToUp,
    ),

    // ✅ HOME & FEATURES
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.patientDashboard,
      page: () => const PatientDashboard(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.aiChat,
      page: () => const AiChatScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.scanner,
      page: () => const MedicineScannerScreen(),
      transition: Transition.zoom,
    ),
    GetPage(
      name: AppRoutes.reports,
      page: () => const ReportsScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.medication,
      page: () => const MedicationScheduleScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.diet,
      page: () => const DietDashboard(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.waterTracker,
      page: () => const WaterTrackerScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.yoga,
      page: () => const YogaDashboard(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.telemedicine,
      page: () => const DoctorsListScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.doctorDashboard,
      page: () => const DoctorDashboard(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}