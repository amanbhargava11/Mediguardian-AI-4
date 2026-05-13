import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class DoctorHeader extends StatelessWidget {
  const DoctorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Back 👨‍⚕️',
                style:
                    AppTextStyles.bodyLarge,
              ),

              const SizedBox(height: 6),

              Text(
                'Dr. Sarah Johnson',
                style:
                    AppTextStyles
                        .headlineMedium,
              ),
            ],
          ),
        ),

        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:
                AppColors.primary.withOpacity(
              0.12,
            ),
          ),
          child: const Icon(
            Icons.person,
            size: 36,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}