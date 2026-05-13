import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class AppointmentCard
    extends StatelessWidget {
  final String doctor;
  final String date;
  final String time;
  final String status;
  final VoidCallback onJoin;

  const AppointmentCard({
    super.key,
    required this.doctor,
    required this.date,
    required this.time,
    required this.status,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary
                      .withOpacity(0.12),
                ),
                child: const Icon(
                  Icons.person,
                  color: AppColors.primary,
                  size: 34,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor,
                      style:
                          AppTextStyles.titleMedium,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '$date • $time',
                      style:
                          AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.green
                      .withOpacity(0.1),
                  borderRadius:
                      BorderRadius.circular(
                    18,
                  ),
                ),
                child: Text(
                  status,
                  style:
                      AppTextStyles.bodySmall,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onJoin,
                  child:
                      const Text('Join Call'),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text(
                    'Reschedule',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}