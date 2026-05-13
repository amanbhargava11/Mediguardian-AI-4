import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class MedicineReminderCard extends StatelessWidget {
  final String name;
  final String dosage;
  final String time;
  final bool taken;
  final VoidCallback onTaken;

  const MedicineReminderCard({
    super.key,
    required this.name,
    required this.dosage,
    required this.time,
    required this.taken,
    required this.onTaken,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient:
                      AppGradients.primaryGradient,
                ),
                child: const Icon(
                  Icons.medication_rounded,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style:
                          AppTextStyles.titleMedium,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      dosage,
                      style:
                          AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  Text(
                    time,
                    style:
                        AppTextStyles.titleMedium,
                  ),

                  const SizedBox(height: 6),

                  Icon(
                    taken
                        ? Icons.check_circle
                        : Icons.access_time_rounded,
                    color: taken
                        ? Colors.green
                        : Colors.orange,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: taken
                  ? null
                  : onTaken,
              style: ElevatedButton.styleFrom(
                backgroundColor: taken
                    ? Colors.green
                    : AppColors.primary,
                padding:
                    const EdgeInsets.symmetric(
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),
              child: Text(
                taken
                    ? 'Taken'
                    : 'Mark as Taken',
              ),
            ),
          ),
        ],
      ),
    );
  }
}