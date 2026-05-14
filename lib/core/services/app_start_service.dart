import 'package:shared_preferences/shared_preferences.dart';

class AppStartService {

  static const String firstTimeKey = "first_time";

  // Check first install
  static Future<bool> isFirstTime() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(firstTimeKey) ?? true;
  }

  // Save onboarding completed
  static Future<void> setNotFirstTime() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(firstTimeKey, false);
  }
}