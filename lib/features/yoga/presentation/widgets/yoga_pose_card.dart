import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class YogaPoseCard extends StatelessWidget {
  final String title;
  final String duration;
  final String level;

  const YogaPoseCard({
    super.key,
    required this.title,
    required this.duration,
    required this.level,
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
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary
                  .withOpacity(0.12),
            ),
            child: const Icon(
              Icons.self_improvement_rounded,
              color: AppColors.primary,
              size: 36,
            ),
          ),

          const SizedBox(width: 18),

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

                const SizedBox(height: 8),

                Text(
                  duration,
                  style:
                      AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),

          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary
                  .withOpacity(0.12),
              borderRadius:
                  BorderRadius.circular(18),
            ),
            child: Text(
              level,
              style:
                  AppTextStyles.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}