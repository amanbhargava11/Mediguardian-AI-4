import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class DoctorProfileScreen
    extends StatelessWidget {
  const DoctorProfileScreen({
    super.key,
  });

  Widget infoTile(
    String title,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
                AppTextStyles.bodyMedium,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style:
                AppTextStyles.titleMedium,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients
              .softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        AppColors.primary
                            .withOpacity(0.12),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 56,
                    color:
                        AppColors.primary,
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'Dr. Sarah Johnson',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 8),

                Text(
                  'Cardiologist',
                  style:
                      AppTextStyles.bodyLarge,
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      infoTile(
                        'Experience',
                        '8 Years',
                      ),

                      infoTile(
                        'Ratings',
                        '4.9 / 5',
                      ),

                      infoTile(
                        'Certifications',
                        'MBBS, MD',
                      ),

                      infoTile(
                        'Consultation Fee',
                        '\$45',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                PrimaryButton(
                  text: 'Edit Profile',
                  icon: Icons.edit,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}