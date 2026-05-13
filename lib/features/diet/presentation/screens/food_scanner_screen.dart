import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class FoodScannerScreen
    extends StatelessWidget {
  const FoodScannerScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const BackButton(),

                    Expanded(
                      child: Text(
                        'Food Scanner',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                Container(
                  width: double.infinity,
                  height: 320,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                      30,
                    ),
                    gradient:
                        LinearGradient(
                      colors: [
                        Colors.black
                            .withOpacity(0.85),
                        Colors.black
                            .withOpacity(0.65),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons
                          .qr_code_scanner_rounded,
                      color: Colors.white,
                      size: 90,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'AI Food Analysis',
                        style:
                            AppTextStyles
                                .titleLarge,
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Text(
                        'Healthy Salad Bowl',
                        style:
                            AppTextStyles
                                .headlineMedium,
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        'Calories: 420 kcal\nProtein: 18g\nCarbs: 26g\nFats: 12g',
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Row(
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  14,
                              vertical: 8,
                            ),
                            decoration:
                                BoxDecoration(
                              color: Colors
                                  .green
                                  .withOpacity(
                                0.12,
                              ),
                              borderRadius:
                                  BorderRadius.circular(
                                18,
                              ),
                            ),
                            child: const Text(
                              'Healthy',
                            ),
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  14,
                              vertical: 8,
                            ),
                            decoration:
                                BoxDecoration(
                              color: AppColors
                                  .primary
                                  .withOpacity(
                                0.12,
                              ),
                              borderRadius:
                                  BorderRadius.circular(
                                18,
                              ),
                            ),
                            child: const Text(
                              'AI Verified',
                            ),
                          ),
                        ],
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