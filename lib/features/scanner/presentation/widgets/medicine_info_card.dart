import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class MedicineInfoCard extends StatelessWidget {
  const MedicineInfoCard({super.key});

  Widget infoTile(
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyMedium,
          ),

          const SizedBox(height: 6),

          Text(
            value,
            style: AppTextStyles.titleMedium,
          ),
        ],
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
                Icons.medication_rounded,
                color: AppColors.primary,
              ),

              const SizedBox(width: 10),

              Text(
                'Paracetamol 650',
                style: AppTextStyles.titleLarge,
              ),
            ],
          ),

          const SizedBox(height: 24),

          infoTile(
            'Dosage',
            '1 Tablet after meal',
          ),

          infoTile(
            'Usage',
            'Used for fever and mild pain relief.',
          ),

          infoTile(
            'Side Effects',
            'Nausea, stomach discomfort.',
          ),

          infoTile(
            'Warnings',
            'Avoid overdose and alcohol consumption.',
          ),
        ],
      ),
    );
  }
}