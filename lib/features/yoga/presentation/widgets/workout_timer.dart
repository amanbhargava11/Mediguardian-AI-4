import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class WorkoutTimer extends StatelessWidget {
  final String time;

  const WorkoutTimer({
    super.key,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.primary,
          width: 12,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary
                .withOpacity(0.25),
            blurRadius: 28,
          ),
        ],
      ),
      child: Center(
        child: Text(
          time,
          style:
              AppTextStyles.headlineMedium,
        ),
      ),
    );
  }
}