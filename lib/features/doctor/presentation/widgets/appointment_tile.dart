import 'package:flutter/material.dart';

import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class AppointmentTile
    extends StatelessWidget {
  final String patient;
  final String time;
  final String status;
  final VoidCallback onTap;

  const AppointmentTile({
    super.key,
    required this.patient,
    required this.time,
    required this.status,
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
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white
                  .withOpacity(0.4),
            ),
            child: const Icon(
              Icons.person,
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
                  patient,
                  style:
                      AppTextStyles.titleMedium,
                ),

                const SizedBox(height: 6),

                Text(
                  time,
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
              color: status == 'Confirmed'
                  ? Colors.green
                      .withOpacity(0.12)
                  : status == 'Pending'
                      ? Colors.orange
                          .withOpacity(0.12)
                      : Colors.blue
                          .withOpacity(0.12),
              borderRadius:
                  BorderRadius.circular(18),
            ),
            child: Text(
              status,
              style:
                  AppTextStyles.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}