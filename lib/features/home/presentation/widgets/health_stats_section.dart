import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/home_controller.dart';

class HealthStatsSection extends StatelessWidget {
  const HealthStatsSection({super.key});

  IconData _icon(String name) {
    switch (name) {
      case 'favorite':
        return Icons.favorite_rounded;
      case 'bed':
        return Icons.bedtime_rounded;
      default:
        return Icons.local_fire_department;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return SizedBox(
      height: 145,
      child: Obx(
        () => ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: controller.stats.length,
          separatorBuilder: (_, __) =>
              const SizedBox(width: 18),
          itemBuilder: (context, index) {
            final stat =
                controller.stats[index];

            return SizedBox(
              width: 180,
              child: GlassCard(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.primary
                            .withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _icon(stat['icon']),
                        color: AppColors.primary,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      stat['value'],
                      style:
                          AppTextStyles.titleLarge,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      stat['title'],
                      style:
                          AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}