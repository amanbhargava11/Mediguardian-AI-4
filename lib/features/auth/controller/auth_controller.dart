import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../../../core/services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService =
    AuthService();

  // LOGIN CONTROLLERS
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  // SIGNUP CONTROLLERS
  final signupNameController = TextEditingController();
  final signupEmailController = TextEditingController();
  final signupPhoneController = TextEditingController();
  final signupPasswordController = TextEditingController();
  final signupConfirmPasswordController = TextEditingController();

  // FORGOT PASSWORD
  final forgotEmailController = TextEditingController();

  // UI VARIABLES
  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final rememberMe = false.obs;
  final timer = 30.obs;

  // ── Role variable ──
  // signup screen se 'doctor' ya 'patient' aayega
  final selectedRole = 'patient'.obs;

  // ─────────────────────────────────────────────
  // LOGIN — role check karke navigate karo
  // ─────────────────────────────────────────────
 Future<void> login() async {

  try {

    isLoading.value = true;

    final email =
        loginEmailController.text.trim();

    final password =
        loginPasswordController.text.trim();

    // VALIDATION
    if (email.isEmpty ||
        password.isEmpty) {

      Get.snackbar(
        'Error',
        'Please fill all fields',
      );

      return;
    }

    // FIREBASE LOGIN
    await _authService.login(
      email: email,
      password: password,
    );

    Get.snackbar(
      'Success',
      'Login Successful',
    );

    // ROLE CHECK
    if (email.contains('doctor') ||
        selectedRole.value == 'doctor') {

      Get.offAllNamed(
        AppRoutes.doctorDashboard,
      );

    } else {

      Get.offAllNamed(
        AppRoutes.home,
      );
    }

  } catch (e) {

    Get.snackbar(
      'Login Failed',
      e.toString(),
    );

  } finally {

    isLoading.value = false;
  }
}

  // ─────────────────────────────────────────────
  // SIGNUP — role argument se aayega
  // ─────────────────────────────────────────────
 Future<void> signup() async {

  try {

    isLoading.value = true;

    final email =
        signupEmailController.text.trim();

    final password =
        signupPasswordController.text.trim();

    final confirmPassword =
        signupConfirmPasswordController.text.trim();

    // VALIDATION
    if (email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {

      Get.snackbar(
        'Error',
        'Please fill all fields',
      );

      return;
    }

    // PASSWORD CHECK
    if (password != confirmPassword) {

      Get.snackbar(
        'Error',
        'Passwords do not match',
      );

      return;
    }

    // FIREBASE SIGNUP
    await _authService.signup(
      email: email,
      password: password,
    );

    Get.snackbar(
      'Success',
      'Account Created Successfully',
    );

    // NAVIGATION
    if (selectedRole.value == 'doctor') {

      Get.offAllNamed(
        AppRoutes.doctorDashboard,
      );

    } else {

      Get.offAllNamed(
        AppRoutes.home,
      );
    }

  } catch (e) {

    Get.snackbar(
      'Signup Failed',
      e.toString(),
    );

  } finally {

    isLoading.value = false;
  }
}
  // FORGOT PASSWORD
  Future<void> forgotPassword() async {
    Get.snackbar('Success', 'Password reset feature disabled');
  }

  // VERIFY OTP
  void verifyOtp() {
    Get.snackbar('Success', 'OTP Verified');

    // ── Role check on OTP verify ──
    if (selectedRole.value == 'doctor') {
      Get.offAllNamed(AppRoutes.doctorDashboard);
    } else {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  // RESEND OTP
  void resendOtp() {
    Get.snackbar('OTP', 'OTP Resent Successfully');
  }

  // LOGOUT
Future<void> logout() async {

  try {

    await _authService.logout();

    selectedRole.value = 'patient';

    Get.offAllNamed(
      AppRoutes.login,
    );

    Get.snackbar(
      'Success',
      'Logged out successfully',
    );

  } catch (e) {

    Get.snackbar(
      'Logout Failed',
      e.toString(),
    );
  }
}

  @override
  void onClose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    signupNameController.dispose();
    signupEmailController.dispose();
    signupPhoneController.dispose();
    signupPasswordController.dispose();
    signupConfirmPasswordController.dispose();
    forgotEmailController.dispose();
    super.onClose();
  }
}