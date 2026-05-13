import 'package:flutter/material.dart';

import '../../../../core/theme/text_styles.dart';

class AbnormalValueTile extends StatelessWidget {
  final String title;
  final String value;
  final String risk;

  const AbnormalValueTile({
    super.key,
    required this.title,
    required this.value,
    required this.risk,
  });

  @override
  Widget build(BuildContext context) {
    final isHigh = risk == 'High';

    return Container(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isHigh
            ? Colors.red.withOpacity(0.08)
            : Colors.orange.withOpacity(0.08),
        borderRadius:
            BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color:
                isHigh ? Colors.red : Colors.orange,
          ),

          const SizedBox(width: 14),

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

                const SizedBox(height: 4),

                Text(
                  value,
                  style:
                      AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),

          Text(
            risk,
            style: AppTextStyles.bodyLarge,
          ),
        ],
      ),
    );
  }
}