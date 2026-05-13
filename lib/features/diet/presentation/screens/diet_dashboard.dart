import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/diet_controller.dart';
import '../widgets/calorie_chart.dart';
import '../widgets/meal_card.dart';
import '../widgets/nutrition_card.dart';
import 'food_scanner_screen.dart';
import 'meal_plan_screen.dart';
import 'nutrition_insights_screen.dart';

class DietDashboard extends StatelessWidget {
  const DietDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(DietController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients
              .softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Diet Dashboard',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 28),

                const Row(
                  children: [
                    NutritionCard(
                      title: 'Calories',
                      value: '1840',
                      icon:
                          Icons.local_fire_department,
                    ),

                    SizedBox(width: 18),

                    NutritionCard(
                      title: 'Meals',
                      value: '6',
                      icon:
                          Icons.restaurant_menu,
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const CalorieChart(),

                const SizedBox(height: 30),

                GlassCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'AI recommends increasing protein intake today.',
                          style:
                              AppTextStyles
                                  .bodyLarge,
                        ),
                      ),

                      const Icon(
                        Icons
                            .auto_awesome_rounded,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () =>
                                const MealPlanScreen(),
                          );
                        },
                        child:
                            const Text('Meal Plan'),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () =>
                                const FoodScannerScreen(),
                          );
                        },
                        child: const Text(
                          'Food Scanner',
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Text(
                  'Today Meals',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 20),

                Obx(
                  () => Column(
                    children:
                        controller.meals
                            .map(
                              (meal) => MealCard(
                                title:
                                    meal['title'],
                                meal:
                                    meal['meal'],
                                calories:
                                    meal['calories'],
                              ),
                            )
                            .toList(),
                  ),
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () {
                    Get.to(
                      () =>
                          const NutritionInsightsScreen(),
                    );
                  },
                  child: const Text(
                    'View Nutrition Insights',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}