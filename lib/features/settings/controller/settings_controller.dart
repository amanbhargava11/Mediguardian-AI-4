import 'package:get/get.dart';

class SettingsController
    extends GetxController {
  final RxBool darkMode = false.obs;

  final RxBool medicationReminder =
      true.obs;

  final RxBool waterReminder = true.obs;

  final RxBool appointmentAlerts =
      true.obs;

  final RxBool aiInsights = true.obs;

  final RxString selectedLanguage =
      'English'.obs;

  void toggleDarkMode(bool value) {
    darkMode.value = value;
  }

  void toggleMedication(bool value) {
    medicationReminder.value = value;
  }

  void toggleWater(bool value) {
    waterReminder.value = value;
  }

  void toggleAppointment(bool value) {
    appointmentAlerts.value = value;
  }

  void toggleAI(bool value) {
    aiInsights.value = value;
  }

  void changeLanguage(
    String language,
  ) {
    selectedLanguage.value = language;
  }
}