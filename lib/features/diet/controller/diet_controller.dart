import 'package:get/get.dart';

class DietController extends GetxController {
  final RxInt calories = 1840.obs;

  final RxDouble protein = 0.72.obs;
  final RxDouble carbs = 0.58.obs;
  final RxDouble fats = 0.44.obs;

  final RxList<Map<String, dynamic>> meals = [
    {
      'title': 'Oatmeal Bowl',
      'meal': 'Breakfast',
      'calories': '320 kcal',
    },
    {
      'title': 'Grilled Chicken Salad',
      'meal': 'Lunch',
      'calories': '540 kcal',
    },
    {
      'title': 'Vegetable Soup',
      'meal': 'Dinner',
      'calories': '280 kcal',
    },
  ].obs;
}