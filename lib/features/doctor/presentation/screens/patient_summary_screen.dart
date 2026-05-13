import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../widgets/patient_overview_card.dart';

class PatientSummaryScreen
    extends StatelessWidget {
  const PatientSummaryScreen({
    super.key,
  });

  Widget infoTile(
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
                        'Patient Summary',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const PatientOverviewCard(),

                const SizedBox(height: 30),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      infoTile(
                        'Patient Name',
                        'Khushi Chouhan',
                      ),

                      infoTile(
                        'Medication',
                        'Paracetamol 650',
                      ),

                      infoTile(
                        'Health Risk',
                        'Low Risk',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons
                            .auto_awesome_rounded,
                        color:
                            AppColors.primary,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'AI Summary: Patient improving steadily with stable vitals.',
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