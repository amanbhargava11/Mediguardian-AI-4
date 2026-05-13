import 'package:get/get.dart';

class PatientController extends GetxController {
  final RxDouble waterProgress = 0.74.obs;

  final RxInt healthScore = 89.obs;

  final RxList<Map<String, dynamic>> timeline = [
    {
      'title': 'Blood Pressure Check',
      'time': '08:30 AM',
      'icon': 'favorite',
    },
    {
      'title': 'Medication Taken',
      'time': '10:00 AM',
      'icon': 'medication',
    },
    {
      'title': 'Yoga Session',
      'time': '06:15 PM',
      'icon': 'yoga',
    },
  ].obs;
}