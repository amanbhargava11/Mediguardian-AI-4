import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';

class AuthController extends GetxController {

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

      await Future.delayed(const Duration(seconds: 1));

      // ── Role check ──
      // Abhi email se role detect kar rahe hain (demo ke liye)
      // Baad mein Firebase se real role aayega
      final email = loginEmailController.text.trim().toLowerCase();

      if (email.contains('doctor') ||
          selectedRole.value == 'doctor') {
        // ── Doctor login ──
        Get.offAllNamed(AppRoutes.doctorDashboard);
      } else {
        // ── Patient login ──
        Get.offAllNamed(AppRoutes.home);
      }

    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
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

      await Future.delayed(const Duration(seconds: 1));

      Get.toNamed(AppRoutes.otp);

    } catch (e) {
      Get.snackbar('Signup Failed', e.toString());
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
    selectedRole.value = 'patient'; // reset
    Get.offAllNamed(AppRoutes.login);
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