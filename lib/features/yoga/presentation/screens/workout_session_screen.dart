import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/yoga_controller.dart';
import '../widgets/breathing_indicator.dart';
import '../widgets/workout_timer.dart';

class WorkoutSessionScreen
    extends StatelessWidget {
  const WorkoutSessionScreen({
    super.key,
  });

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
          child: Padding(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              children: [
                Row(
                  children: [
                    const BackButton(),

                    Expanded(
                      child: Text(
                        'Workout Session',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                const WorkoutTimer(
                  time: '18:42',
                ),

                const SizedBox(height: 40),

                Text(
                  'Mountain Pose',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 12),

                Text(
                  'Maintain posture and breathe deeply.',
                  textAlign: TextAlign.center,
                  style:
                      AppTextStyles.bodyLarge,
                ),

                const SizedBox(height: 40),

                const BreathingIndicator(),

                const Spacer(),

                Obx(
                  () => LinearProgressIndicator(
                    value: controller
                        .sessionProgress
                        .value,
                    color:
                        AppColors.primary,
                    backgroundColor:
                        AppColors.border,
                    minHeight: 10,
                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            controller
                                .togglePause,
                        icon: Obx(
                          () => Icon(
                            controller
                                    .isPaused
                                    .value
                                ? Icons.play_arrow
                                : Icons.pause,
                          ),
                        ),
                        label: Obx(
                          () => Text(
                            controller
                                    .isPaused
                                    .value
                                ? 'Resume'
                                : 'Pause',
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.back();
                        },
                        icon: const Icon(
                          Icons.stop,
                        ),
                        label: const Text(
                          'End Session',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}