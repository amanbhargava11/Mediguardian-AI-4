import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class MealCard extends StatelessWidget {
  final String title;
  final String meal;
  final String calories;

  const MealCard({
    super.key,
    required this.title,
    required this.meal,
    required this.calories,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary
                  .withOpacity(0.12),
            ),
            child: const Icon(
              Icons.restaurant_rounded,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      AppTextStyles.titleMedium,
                ),

                const SizedBox(height: 6),

                Text(
                  meal,
                  style:
                      AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),

          Text(
            calories,
            style:
                AppTextStyles.titleMedium,
          ),
        ],
      ),
    );
  }
}