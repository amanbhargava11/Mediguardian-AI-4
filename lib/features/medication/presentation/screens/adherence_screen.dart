import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../widgets/adherence_chart.dart';

class AdherenceScreen
    extends StatelessWidget {
  const AdherenceScreen({
    super.key,
  });

  Widget insightTile(
    String title,
    String subtitle,
    IconData icon,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 18),
      child: GlassCard(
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
                        AppTextStyles
                            .titleMedium,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    subtitle,
                    style:
                        AppTextStyles
                            .bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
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
                        'Medication Adherence',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const AdherenceChart(),

                const SizedBox(height: 30),

                insightTile(
                  'AI Insight',
                  'You are maintaining excellent medication consistency.',
                  Icons.auto_awesome_rounded,
                ),

                insightTile(
                  'Weekly Progress',
                  'Medication intake improved by 12% this week.',
                  Icons.trending_up_rounded,
                ),

                insightTile(
                  'Upcoming Alert',
                  'Vitamin D reminder scheduled at 08:00 PM.',
                  Icons.notifications_active,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}