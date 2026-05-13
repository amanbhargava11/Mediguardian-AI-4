import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/diet_controller.dart';

class CalorieChart extends StatelessWidget {
  const CalorieChart({super.key});

  Widget progressTile(
    String title,
    double value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style:
                    AppTextStyles.bodyMedium,
              ),

              const Spacer(),

              Text(
                '${(value * 100).toInt()}%',
                style:
                    AppTextStyles.titleMedium,
              ),
            ],
          ),

          const SizedBox(height: 10),

          LinearProgressIndicator(
            value: value,
            color: AppColors.primary,
            backgroundColor:
                AppColors.border,
            minHeight: 10,
            borderRadius:
                BorderRadius.circular(20),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<DietController>();

    return GlassCard(
      child: Obx(
        () => Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              'Nutrition Breakdown',
              style:
                  AppTextStyles.titleLarge,
            ),

            const SizedBox(height: 24),

            progressTile(
              'Protein',
              controller.protein.value,
            ),

            progressTile(
              'Carbs',
              controller.carbs.value,
            ),

            progressTile(
              'Fats',
              controller.fats.value,
            ),
          ],
        ),
      ),
    );
  }
}