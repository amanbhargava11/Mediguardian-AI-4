import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class ProgressChart extends StatelessWidget {
  const ProgressChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final values = [
      0.4,
      0.6,
      0.8,
      0.7,
      1.0,
      0.9,
      0.75,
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
                  width: 22,
                  height: value * 140,
                  decoration: BoxDecoration(
                    color:
                        AppColors.primary,
                    borderRadius:
                        BorderRadius.circular(
                      18,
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