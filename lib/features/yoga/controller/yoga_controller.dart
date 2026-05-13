import 'package:get/get.dart';

class YogaController
    extends GetxController {

  final caloriesBurned = 320.obs;

  final streak = 12.obs;

  final sessionProgress = 0.6.obs;

  final isPaused = false.obs;

  final yogaPlans = [
    {
      'title': 'Morning Energy',
      'duration': '20 min',
    },
    {
      'title': 'Stress Relief',
      'duration': '15 min',
    },
    {
      'title': 'Deep Meditation',
      'duration': '30 min',
    },
  ].obs;

  void togglePause() {
    isPaused.value =
        !isPaused.value;
  }
}