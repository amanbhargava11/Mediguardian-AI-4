import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class AnalyticsCards extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const AnalyticsCards({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GlassCard(
        child: Column(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 34,
            ),

            const SizedBox(height: 18),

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
}