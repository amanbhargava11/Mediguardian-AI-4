import 'package:get/get.dart';

class DoctorController extends GetxController {
  final RxInt todayAppointments = 12.obs;

  final RxInt activePatients = 48.obs;

  final RxDouble revenue = 1240.0.obs;

  final RxList<Map<String, dynamic>>
      appointments = [
    {
      'patient': 'Khushi Chouhan',
      'time': '10:00 AM',
      'status': 'Confirmed',
    },
    {
      'patient': 'Khushi Chouhan',
      'time': '11:30 AM',
      'status': 'Pending',
    },
    {
      'patient': 'Rajendra Singh',
      'time': '02:00 PM',
      'status': 'Completed',
    },
  ].obs;
}