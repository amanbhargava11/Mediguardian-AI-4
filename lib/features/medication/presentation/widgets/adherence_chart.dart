import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/medication_controller.dart';

class AdherenceChart extends StatelessWidget {
  const AdherenceChart({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<MedicationController>();

    return GlassCard(
      child: Column(
        children: [
          Text(
            'Weekly Adherence',
            style:
                AppTextStyles.titleLarge,
          ),

          const SizedBox(height: 28),

          SizedBox(
            width: 180,
            height: 180,
            child: Obx(
              () =>
                  CircularProgressIndicator(
                value:
                    controller.adherence.value,
                strokeWidth: 16,
                backgroundColor:
                    AppColors.border,
                color: AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: 24),

          Obx(
            () => Text(
              '${(controller.adherence.value * 100).toInt()}%',
              style: AppTextStyles
                  .headlineMedium,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Excellent consistency this week.',
            style:
                AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}