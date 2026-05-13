import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class MedicineVerificationScreen
    extends StatelessWidget {
  const MedicineVerificationScreen({
    super.key,
  });

  Widget verificationTile(
    String title,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
                AppTextStyles.bodyMedium,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style:
                AppTextStyles.titleMedium,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                        'Medicine Verification',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                      32,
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
                      Row(
                        children: [
                          const Icon(
                            Icons
                                .verified_rounded,
                            color:
                                Colors.green,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Text(
                            'AI Match Result',
                            style:
                                AppTextStyles
                                    .titleLarge,
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      verificationTile(
                        'Medicine',
                        'Paracetamol 650',
                      ),

                      verificationTile(
                        'Dosage Match',
                        'Verified Correct',
                      ),

                      verificationTile(
                        'Safety Status',
                        'Safe for scheduled use',
                      ),

                      Container(
                        padding:
                            const EdgeInsets.all(
                          18,
                        ),
                        decoration:
                            BoxDecoration(
                          color: Colors.orange
                              .withOpacity(
                            0.08,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons
                                  .warning_amber_rounded,
                              color:
                                  Colors.orange,
                            ),

                            const SizedBox(
                              width: 12,
                            ),

                            Expanded(
                              child: Text(
                                'Avoid taking with alcohol or on empty stomach.',
                                style:
                                    AppTextStyles
                                        .bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                PrimaryButton(
                  text: 'Scan Another Medicine',
                  icon:
                      Icons.refresh_rounded,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}