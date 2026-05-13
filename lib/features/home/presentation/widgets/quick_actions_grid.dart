import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  static final List<Map<String, dynamic>> _actions = [
    {
      'title': 'Scan Medicine',
      'icon': Icons.qr_code_scanner_rounded,
    },
    {
      'title': 'AI Chat',
      'icon': Icons.smart_toy_rounded,
    },
    {
      'title': 'Upload Report',
      'icon': Icons.upload_file_rounded,
    },
    {
      'title': 'Book Doctor',
      'icon': Icons.medical_services_rounded,
    },
    {
      'title': 'Water Tracker',
      'icon': Icons.water_drop_rounded,
    },
    {
      'title': 'Yoga Plans',
      'icon': Icons.self_improvement_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: _actions.length,
      shrinkWrap: true,
      physics:
          const NeverScrollableScrollPhysics(),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 18,
        crossAxisSpacing: 18,
        childAspectRatio: 1.05,
      ),
      itemBuilder: (context, index) {
        final item = _actions[index];

        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius:
                BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withOpacity(0.6),
            ),
            boxShadow: [
              BoxShadow(
                color:
                    AppColors.primary.withOpacity(
                  0.08,
                ),
                blurRadius: 24,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  gradient:
                      AppGradients.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item['icon'],
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(height: 18),

              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: Text(
                  item['title'],
                  textAlign: TextAlign.center,
                  style:
                      AppTextStyles.titleMedium,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}