import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class DailyWaterChart
    extends StatelessWidget {
  const DailyWaterChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final values = [
      0.4,
      0.7,
      0.5,
      0.9,
      0.8,
      0.6,
      1.0,
    ];

    return GlassCard(
      child: SizedBox(
        height: 180,
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,
          crossAxisAlignment:
              CrossAxisAlignment.end,
          children: values
              .map(
                (value) => Container(
                  width: 24,
                  height: value * 140,
                  decoration: BoxDecoration(
                    color:
                        AppColors.primary,
                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}