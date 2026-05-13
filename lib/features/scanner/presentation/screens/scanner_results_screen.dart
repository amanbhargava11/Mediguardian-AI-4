import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/scanner_controller.dart';
import '../widgets/medicine_info_card.dart';

class ScannerResultsScreen
    extends StatelessWidget {
  const ScannerResultsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<ScannerController>();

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
                    IconButton(
                      onPressed: Get.back,
                      icon: const Icon(
                        Icons
                            .arrow_back_ios_new_rounded,
                      ),
                    ),

                    Expanded(
                      child: Text(
                        'Scan Results',
                        style:
                            AppTextStyles
                                .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const MedicineInfoCard(),

                const SizedBox(height: 24),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'AI Confidence',
                        style:
                            AppTextStyles
                                .titleLarge,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Obx(
                        () => Column(
                          children: [
                            LinearProgressIndicator(
                              value: controller
                                  .confidence
                                  .value,
                              color:
                                  AppColors
                                      .primary,
                              backgroundColor:
                                  AppColors
                                      .border,
                              minHeight: 10,
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                20,
                              ),
                            ),

                            const SizedBox(
                              height: 14,
                            ),

                            Text(
                              '${(controller.confidence.value * 100).toInt()}% Accuracy',
                              style: AppTextStyles
                                  .titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'Safety Score',
                        style:
                            AppTextStyles
                                .titleLarge,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Obx(
                        () => Column(
                          children: [
                            LinearProgressIndicator(
                              value: controller
                                  .safetyScore
                                  .value,
                              color:
                                  Colors.green,
                              backgroundColor:
                                  AppColors
                                      .border,
                              minHeight: 10,
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                20,
                              ),
                            ),

                            const SizedBox(
                              height: 14,
                            ),

                            Text(
                              '${(controller.safetyScore.value * 100).toInt()}% Safe',
                              style: AppTextStyles
                                  .titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons
                                .warning_amber_rounded,
                            color: Colors.orange,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Text(
                            'AI Recommendation',
                            style:
                                AppTextStyles
                                    .titleLarge,
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Text(
                        'Avoid taking this medicine on an empty stomach. Maintain hydration during usage.',
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                PrimaryButton(
                  text:
                      'Analyze Skin Infection',
                  icon: Icons
                      .medical_services_rounded,
                  onPressed: () {
                    Get.to(
                      () =>
                          const InfectionAnalysisScreen(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfectionAnalysisScreen
    extends StatelessWidget {
  const InfectionAnalysisScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}