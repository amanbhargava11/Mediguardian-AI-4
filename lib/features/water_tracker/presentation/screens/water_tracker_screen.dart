import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/water_tracker_controller.dart';
import '../widgets/daily_water_chart.dart';
import '../widgets/water_progress_card.dart';

class WaterTrackerScreen
    extends StatelessWidget {
  const WaterTrackerScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(
      WaterTrackerController(),
    );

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
                  'Water Tracker',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 30),

                const WaterProgressCard(),

                const SizedBox(height: 30),

                PrimaryButton(
                  text: 'Add Water',
                  icon:
                      Icons.water_drop_rounded,
                  onPressed:
                      controller.addWater,
                ),

                const SizedBox(height: 30),

                const DailyWaterChart(),

                const SizedBox(height: 30),

                GlassCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons
                            .notifications_active,
                        color:
                            AppColors.primary,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'AI Reminder: Drink water every 2 hours.',
                          style:
                              AppTextStyles
                                  .bodyLarge,
                        ),
                      ),
                    ],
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