import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class NutritionInsightsScreen
    extends StatelessWidget {
  const NutritionInsightsScreen({
    super.key,
  });

  Widget insightCard(
    String title,
    String subtitle,
    IconData icon,
  ) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary
                  .withOpacity(0.12),
            ),
            child: Icon(
              icon,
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
                  subtitle,
                  style:
                      AppTextStyles.bodyMedium,
                ),
              ],
            ),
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
                        'Nutrition Insights',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                insightCard(
                  'Protein Intake',
                  'Your daily protein intake is below optimal levels.',
                  Icons.fitness_center,
                ),

                insightCard(
                  'Hydration',
                  'Maintain hydration to improve metabolism.',
                  Icons.water_drop_rounded,
                ),

                insightCard(
                  'AI Suggestion',
                  'Add more green vegetables and fruits to your meals.',
                  Icons.auto_awesome_rounded,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}