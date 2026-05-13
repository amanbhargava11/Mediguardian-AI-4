import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class ProfileHeader
    extends StatelessWidget {
  const ProfileHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:
                AppColors.primary.withOpacity(
              0.12,
            ),
          ),
          child: const Icon(
            Icons.person,
            size: 54,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          'Khushi Chouhan',
          style:
              AppTextStyles.headlineMedium,
        ),

        const SizedBox(height: 8),

        Text(
          'Premium Healthcare Member',
          style:
              AppTextStyles.bodyLarge,
        ),
      ],
    );
  }
}