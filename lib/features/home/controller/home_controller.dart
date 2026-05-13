import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxInt currentIndex = 0.obs;

  final RxDouble waterProgress = 0.72.obs;

  final RxInt healthScore = 86.obs;

  final RxList<Map<String, dynamic>> stats = [
    {
      'title': 'Heart Rate',
      'value': '76 bpm',
      'icon': 'favorite',
    },
    {
      'title': 'Sleep',
      'value': '7h 42m',
      'icon': 'bed',
    },
    {
      'title': 'Calories',
      'value': '1840',
      'icon': 'local_fire_department',
    },
  ].obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}