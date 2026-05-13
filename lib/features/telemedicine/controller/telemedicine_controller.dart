import 'package:get/get.dart';

class TelemedicineController
    extends GetxController {
  final RxString selectedSpecialization =
      'All'.obs;

  final RxString selectedTime =
      '10:00 AM'.obs;

  final RxList<Map<String, dynamic>> doctors = [
    {
      'name': 'Dr. Sarah Johnson',
      'specialization': 'Cardiologist',
      'experience': '8 Years',
      'rating': '4.9',
      'online': true,
    },
    {
      'name': 'Dr. Michael Lee',
      'specialization': 'Dermatologist',
      'experience': '5 Years',
      'rating': '4.7',
      'online': false,
    },
    {
      'name': 'Dr. Emma Watson',
      'specialization': 'Neurologist',
      'experience': '10 Years',
      'rating': '4.8',
      'online': true,
    },
  ].obs;

  final RxList<String> slots = [
    '09:00 AM',
    '10:00 AM',
    '11:30 AM',
    '02:00 PM',
    '04:30 PM',
  ].obs;

  void selectTime(String time) {
    selectedTime.value = time;
  }

  void selectSpecialization(
    String specialization,
  ) {
    selectedSpecialization.value =
        specialization;
  }
}