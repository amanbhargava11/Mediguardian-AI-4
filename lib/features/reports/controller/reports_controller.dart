import 'package:get/get.dart';

class ReportsController extends GetxController {
  final RxString selectedFilter = 'All'.obs;

  final RxDouble uploadProgress = 0.68.obs;

  final RxList<Map<String, dynamic>> reports = [
    {
      'title': 'Blood Test Report',
      'date': '12 May 2026',
      'type': 'PDF',
      'status': 'Analyzed',
    },
    {
      'title': 'Heart Health Scan',
      'date': '08 May 2026',
      'type': 'Image',
      'status': 'Pending',
    },
    {
      'title': 'Diabetes Report',
      'date': '02 May 2026',
      'type': 'PDF',
      'status': 'Analyzed',
    },
  ].obs;

  final RxList<Map<String, dynamic>>
      abnormalValues = [
    {
      'title': 'Blood Sugar',
      'value': '168 mg/dL',
      'risk': 'High',
    },
    {
      'title': 'Vitamin D',
      'value': '18 ng/mL',
      'risk': 'Low',
    },
  ].obs;

  void updateFilter(String filter) {
    selectedFilter.value = filter;
  }
}