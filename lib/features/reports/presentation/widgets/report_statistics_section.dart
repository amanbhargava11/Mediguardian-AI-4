import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class ReportStatisticsSection
    extends StatelessWidget {
  const ReportStatisticsSection({
    super.key,
  });

  Widget statCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: GlassCard(
        child: Column(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 34,
            ),

            const SizedBox(height: 16),

            Text(
              value,
              style:
                  AppTextStyles.headlineMedium,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              textAlign: TextAlign.center,
              style:
                  AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        statCard(
          'Reports',
          '24',
          Icons.description_rounded,
        ),

        const SizedBox(width: 18),

        statCard(
          'AI Accuracy',
          '96%',
          Icons.analytics_rounded,
        ),

        const SizedBox(width: 18),

        statCard(
          'Alerts',
          '3',
          Icons.warning_rounded,
        ),
      ],
    );
  }
}