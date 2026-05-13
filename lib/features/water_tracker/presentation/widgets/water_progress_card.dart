import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/water_tracker_controller.dart';

class WaterProgressCard
    extends StatelessWidget {
  const WaterProgressCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<WaterTrackerController>();

    return GlassCard(
      child: Obx(
        () => Column(
          children: [
            SizedBox(
              width: 180,
              height: 180,
              child:
                  CircularProgressIndicator(
                value:
                    controller.progress.value,
                strokeWidth: 16,
                backgroundColor:
                    AppColors.border,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              '${controller.intake.value}/${controller.goal.value} Glasses',
              style:
                  AppTextStyles.titleLarge,
            ),

            const SizedBox(height: 12),

            Text(
              'Daily hydration goal',
              style:
                  AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}