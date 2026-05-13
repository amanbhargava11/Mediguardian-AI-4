import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class ReportCard extends StatelessWidget {
  final String title;
  final String date;
  final String type;
  final String status;
  final VoidCallback? onTap;

  const ReportCard({
    super.key,
    required this.title,
    required this.date,
    required this.type,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: AppColors.primary
                      .withOpacity(0.12),
                  borderRadius:
                      BorderRadius.circular(
                    18,
                  ),
                ),
                child: Icon(
                  type == 'PDF'
                      ? Icons.picture_as_pdf
                      : Icons.image_rounded,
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
                      date,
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
                  color: status == 'Analyzed'
                      ? Colors.green
                          .withOpacity(0.12)
                      : Colors.orange
                          .withOpacity(0.12),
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
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.visibility_rounded,
                  ),
                  label: const Text(
                    'Preview',
                  ),
                ),
              ),

              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.download_rounded,
                  ),
                  label: const Text(
                    'Download',
                  ),
                ),
              ),

              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_rounded,
                  ),
                  label: const Text(
                    'Share',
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