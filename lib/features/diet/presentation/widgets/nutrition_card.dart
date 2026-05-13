import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class NutritionCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const NutritionCard({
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

            const SizedBox(height: 16),

            Text(
              value,
              style:
                  AppTextStyles.headlineMedium,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style:
                  AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}