import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class DoctorCard extends StatelessWidget {
  final String name;
  final String specialization;
  final String experience;
  final String rating;
  final bool online;
  final VoidCallback onTap;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialization,
    required this.experience,
    required this.rating,
    required this.online,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      onTap: onTap,
      child: Row(
        children: [
          Stack(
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
                  Icons.person_rounded,
                  size: 38,
                  color: AppColors.primary,
                ),
              ),

              Positioned(
                right: 4,
                bottom: 4,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: online
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 18),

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
                  specialization,
                  style:
                      AppTextStyles.bodyMedium,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary
                            .withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),
                      ),
                      child: Text(
                        experience,
                        style:
                            AppTextStyles
                                .bodySmall,
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Icon(
                      Icons.star_rounded,
                      color: Colors.amber,
                      size: 18,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      rating,
                      style:
                          AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}