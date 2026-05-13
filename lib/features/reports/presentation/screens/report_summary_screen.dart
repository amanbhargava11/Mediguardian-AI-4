import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/reports_controller.dart';
import '../widgets/abnormal_value_tile.dart';

class ReportSummaryScreen
    extends StatelessWidget {
  const ReportSummaryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<ReportsController>();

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
                        'AI Report Summary',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Column(
                    children: [
                      const SizedBox(
                        width: 170,
                        height: 170,
                        child:
                            CircularProgressIndicator(
                          value: 0.84,
                          strokeWidth: 14,
                          backgroundColor:
                              AppColors.border,
                          color:
                              AppColors.primary,
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      Text(
                        '84 Health Score',
                        style:
                            AppTextStyles
                                .headlineMedium,
                      ),

                      const SizedBox(
                        height: 14,
                      ),

                      Text(
                        'Overall health condition is stable with minor abnormalities detected.',
                        textAlign:
                            TextAlign.center,
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  'Abnormal Values',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 20),

                Obx(
                  () => Column(
                    children:
                        controller
                            .abnormalValues
                            .map(
                              (item) =>
                                  AbnormalValueTile(
                                title:
                                    item['title'],
                                value:
                                    item['value'],
                                risk:
                                    item['risk'],
                              ),
                            )
                            .toList(),
                  ),
                ),

                const SizedBox(height: 28),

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
                                .recommend_rounded,
                            color:
                                AppColors
                                    .primary,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Text(
                            'AI Recommendations',
                            style:
                                AppTextStyles
                                    .titleLarge,
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 22,
                      ),

                      Text(
                        '• Increase Vitamin D intake.\n\n• Reduce sugar consumption.\n\n• Maintain hydration and regular exercise.\n\n• Follow up with doctor if symptoms persist.',
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'Simplified Explanation',
                        style:
                            AppTextStyles
                                .titleLarge,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Text(
                        'Your blood sugar levels are slightly above normal and Vitamin D levels are lower than recommended. Overall health condition is manageable with lifestyle improvements.',
                        style:
                            AppTextStyles
                                .bodyLarge,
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