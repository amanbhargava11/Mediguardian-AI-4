import 'package:get/get.dart';

class MedicationController extends GetxController {
  final RxDouble adherence = 0.92.obs;

  final RxBool reminderEnabled = true.obs;

  final RxList<Map<String, dynamic>> medicines = [
    {
      'name': 'Paracetamol 650',
      'time': '08:00 AM',
      'dosage': '1 Tablet',
      'taken': false,
      'period': 'Morning',
    },
    {
      'name': 'Vitamin D',
      'time': '02:00 PM',
      'dosage': '2 Capsules',
      'taken': true,
      'period': 'Afternoon',
    },
    {
      'name': 'Omega 3',
      'time': '09:00 PM',
      'dosage': '1 Capsule',
      'taken': false,
      'period': 'Night',
    },
  ].obs;

  void toggleReminder(bool value) {
    reminderEnabled.value = value;
  }

  void markAsTaken(int index) {
    medicines[index]['taken'] = true;
    medicines.refresh();
  }
}