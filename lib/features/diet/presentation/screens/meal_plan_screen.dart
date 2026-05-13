import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../widgets/meal_card.dart';

class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                Row(
                  children: [
                    const BackButton(),

                    Expanded(
                      child: Text(
                        'Meal Plan',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Text(
                  'Breakfast',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 18),

                const MealCard(
                  title: 'Protein Oats',
                  meal: 'Breakfast',
                  calories: '320 kcal',
                ),

                const SizedBox(height: 20),

                Text(
                  'Lunch',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 18),

                const MealCard(
                  title:
                      'Chicken Brown Rice Bowl',
                  meal: 'Lunch',
                  calories: '540 kcal',
                ),

                const SizedBox(height: 20),

                Text(
                  'Dinner',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 18),

                const MealCard(
                  title: 'Vegetable Soup',
                  meal: 'Dinner',
                  calories: '280 kcal',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}