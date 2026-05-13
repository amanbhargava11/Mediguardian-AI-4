import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/yoga_controller.dart';
import '../widgets/progress_chart.dart';

class ProgressTrackerScreen
    extends StatelessWidget {
  const ProgressTrackerScreen({
    super.key,
  });

  Widget analyticsTile(
    String title,
    String value,
    IconData icon,
  ) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary
                  .withOpacity(0.12),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      AppTextStyles
                          .titleMedium,
                ),

                const SizedBox(height: 6),

                Text(
                  value,
                  style:
                      AppTextStyles
                          .bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<YogaController>();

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
                        'Progress Tracker',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const ProgressChart(),

                const SizedBox(height: 30),

                Obx(
                  () => analyticsTile(
                    'Calories Burned',
                    '${controller.caloriesBurned.value} kcal',
                    Icons.local_fire_department,
                  ),
                ),

                Obx(
                  () => analyticsTile(
                    'Current Streak',
                    '${controller.streak.value} Days',
                    Icons.bolt_rounded,
                  ),
                ),

                analyticsTile(
                  'Wellness Score',
                  '92%',
                  Icons.favorite_rounded,
                ),

                analyticsTile(
                  'Goal Completion',
                  'Excellent progress this week.',
                  Icons.flag_rounded,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}