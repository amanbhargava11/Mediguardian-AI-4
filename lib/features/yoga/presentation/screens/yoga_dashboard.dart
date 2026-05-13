import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/yoga_controller.dart';
import '../widgets/breathing_indicator.dart';
import '../widgets/progress_chart.dart';
import '../widgets/yoga_pose_card.dart';
import 'progress_tracker_screen.dart';
import 'workout_session_screen.dart';
import 'yoga_plan_screen.dart';

class YogaDashboard extends StatelessWidget {
  const YogaDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(YogaController());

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
                  'Yoga & Wellness',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 28),

                GlassCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            Text(
                              'AI Wellness Insight',
                              style:
                                  AppTextStyles
                                      .titleLarge,
                            ),

                            const SizedBox(
                              height: 12,
                            ),

                            Text(
                              'Daily meditation and breathing exercises can reduce stress levels significantly.',
                              style:
                                  AppTextStyles
                                      .bodyLarge,
                            ),
                          ],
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

                const Center(
                  child:
                      BreathingIndicator(),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () =>
                                const YogaPlanScreen(),
                          );
                        },
                        child:
                            const Text('Yoga Plans'),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () =>
                                const WorkoutSessionScreen(),
                          );
                        },
                        child:
                            const Text(
                          'Start Session',
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Text(
                  'Recommended Plans',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 18),

                Obx(
                  () => Column(
                    children:
                        controller
                            .yogaPlans
                            .map(
                              (plan) =>
                                  YogaPoseCard(
                                title: plan['title'] ?? '',

                                duration: plan['duration'] ?? '',

                                level: plan['level'] ?? '',
                              ),
                            )
                            .toList(),
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    Get.to(
                      () =>
                          const ProgressTrackerScreen(),
                    );
                  },
                  child: const Text(
                    'View Progress',
                  ),
                ),

                const SizedBox(height: 30),

                const ProgressChart(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}