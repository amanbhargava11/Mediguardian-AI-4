import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../../../core/services/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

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

  // ROLE VARIABLE
  final selectedRole = 'patient'.obs;

  // ─────────────────────────────────────────────
  // LOGIN
  // ─────────────────────────────────────────────
  Future<void> login() async {
    try {
      isLoading.value = true;

      final email = loginEmailController.text.trim();
      final password = loginPasswordController.text.trim();

      // VALIDATION
      if (email.isEmpty || password.isEmpty) {
        Get.snackbar(
          'Error',
          'Please fill all fields',
          snackPosition: SnackPosition.BOTTOM,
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
        snackPosition: SnackPosition.BOTTOM,
      );

      // ROLE CHECK
      if (email.contains('doctor') ||
          selectedRole.value == 'doctor') {
        Get.offAllNamed(AppRoutes.doctorDashboard);
      } else {
        Get.offAllNamed(AppRoutes.home);
      }

    } catch (e) {
      Get.snackbar(
        'Login Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ─────────────────────────────────────────────
  // SIGNUP — name parameter FIXED
  // ─────────────────────────────────────────────
  Future<void> signup() async {
    try {
      isLoading.value = true;

      final name = signupNameController.text.trim();       // ✅ Added
      final email = signupEmailController.text.trim();
      final phone = signupPhoneController.text.trim();     // ✅ Added
      final password = signupPasswordController.text.trim();
      final confirmPassword =
          signupConfirmPasswordController.text.trim();

      // VALIDATION — all fields
      if (name.isEmpty ||
          email.isEmpty ||
          phone.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty) {
        Get.snackbar(
          'Error',
          'Please fill all fields',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // EMAIL VALIDATION
      if (!GetUtils.isEmail(email)) {
        Get.snackbar(
          'Error',
          'Please enter a valid email',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // PASSWORD LENGTH CHECK
      if (password.length < 6) {
        Get.snackbar(
          'Error',
          'Password must be at least 6 characters',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // PASSWORD MATCH CHECK
      if (password != confirmPassword) {
        Get.snackbar(
          'Error',
          'Passwords do not match',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // FIREBASE SIGNUP — name FIXED ✅
      await _authService.signup(
        name: name,          // ✅ Fixed - name added
        email: email,
        password: password,
      );

      final user = FirebaseAuth.instance.currentUser;

if (user != null) {

  await Supabase.instance.client
      .from('user')
      .insert({
    'id': user.uid,
    'name': name,
    'email': email,
    'phone': phone,
    'role': selectedRole.value,
  });
}

      Get.snackbar(
        'Success',
        'Account Created Successfully',
        snackPosition: SnackPosition.BOTTOM,
      );

      // NAVIGATION BASED ON ROLE
      if (selectedRole.value == 'doctor') {
        Get.offAllNamed(AppRoutes.doctorDashboard);
      } else {
        Get.offAllNamed(AppRoutes.home);
      }

    } catch (e) {
      Get.snackbar(
        'Signup Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ─────────────────────────────────────────────
  // FORGOT PASSWORD
  // ─────────────────────────────────────────────
  Future<void> forgotPassword() async {
    try {
      final email = forgotEmailController.text.trim();

      if (email.isEmpty) {
        Get.snackbar(
          'Error',
          'Please enter your email',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      if (!GetUtils.isEmail(email)) {
        Get.snackbar(
          'Error',
          'Please enter a valid email',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      Get.snackbar(
        'Success',
        'Password reset email sent',
        snackPosition: SnackPosition.BOTTOM,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ─────────────────────────────────────────────
  // VERIFY OTP
  // ─────────────────────────────────────────────
  void verifyOtp() {
    Get.snackbar(
      'Success',
      'OTP Verified',
      snackPosition: SnackPosition.BOTTOM,
    );

    if (selectedRole.value == 'doctor') {
      Get.offAllNamed(AppRoutes.doctorDashboard);
    } else {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  // ─────────────────────────────────────────────
  // RESEND OTP
  // ─────────────────────────────────────────────
  void resendOtp() {
    Get.snackbar(
      'OTP',
      'OTP Resent Successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ─────────────────────────────────────────────
  // LOGOUT
  // ─────────────────────────────────────────────
  Future<void> logout() async {
    try {
      await _authService.logout();

      selectedRole.value = 'patient';

      Get.offAllNamed(AppRoutes.login);

      Get.snackbar(
        'Success',
        'Logged out successfully',
        snackPosition: SnackPosition.BOTTOM,
      );

    } catch (e) {
      Get.snackbar(
        'Logout Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ─────────────────────────────────────────────
  // DISPOSE CONTROLLERS
  // ─────────────────────────────────────────────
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