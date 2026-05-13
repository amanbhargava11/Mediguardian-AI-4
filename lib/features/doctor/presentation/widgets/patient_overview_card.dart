import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class PatientOverviewCard
    extends StatelessWidget {
  const PatientOverviewCard({
    super.key,
  });

  Widget vitalTile(
    String title,
    String value,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              AppColors.primary.withOpacity(
            0.08,
          ),
          borderRadius:
              BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(
              value,
              style:
                  AppTextStyles.titleLarge,
            ),

            const SizedBox(height: 6),

            Text(
              title,
              style:
                  AppTextStyles.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.health_and_safety,
                color: AppColors.primary,
              ),

              const SizedBox(width: 12),

              Text(
                'Patient Overview',
                style:
                    AppTextStyles.titleLarge,
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              vitalTile(
                'Heart Rate',
                '82 BPM',
              ),

              const SizedBox(width: 16),

              vitalTile(
                'Blood Pressure',
                '120/80',
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            'AI Summary: Patient condition stable with minor stress indicators.',
            style:
                AppTextStyles.bodyLarge,
          ),
        ],
      ),
    );
  }
}