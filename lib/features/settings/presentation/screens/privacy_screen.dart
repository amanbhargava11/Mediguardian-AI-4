import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class PrivacyScreen
    extends StatelessWidget {
  const PrivacyScreen({
    super.key,
  });

  Widget privacyTile(
    String title,
    String subtitle,
  ) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Row(
        children: [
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
                  subtitle,
                  style:
                      AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),

          Switch(
            value: true,
            onChanged: (_) {},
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
          child: Padding(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const BackButton(),

                    Expanded(
                      child: Text(
                        'Privacy Settings',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                privacyTile(
                  'Medical Data Protection',
                  'Protect sensitive medical records.',
                ),

                privacyTile(
                  'AI Data Usage',
                  'Allow AI to improve recommendations.',
                ),

                privacyTile(
                  'Permissions Access',
                  'Manage app permissions and controls.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}