import 'package:get/get.dart';

class NotificationsController
    extends GetxController {
  final RxList<Map<String, dynamic>>
      notifications = [
    {
      'title': 'Medication Reminder',
      'subtitle':
          'Take Paracetamol 650 after breakfast.',
      'time': '10 min ago',
      'read': false,
    },
    {
      'title': 'Appointment Alert',
      'subtitle':
          'Consultation with Dr. Sarah at 4 PM.',
      'time': '1 hour ago',
      'read': true,
    },
    {
      'title': 'Water Intake Reminder',
      'subtitle':
          'Drink one glass of water now.',
      'time': '2 hours ago',
      'read': false,
    },
  ].obs;

  void markAsRead(int index) {
    notifications[index]['read'] = true;
    notifications.refresh();
  }
}