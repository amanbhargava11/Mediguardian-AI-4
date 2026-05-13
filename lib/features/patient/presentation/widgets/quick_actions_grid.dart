import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';

class PatientQuickActionsGrid
    extends StatelessWidget {
  const PatientQuickActionsGrid({super.key});

  static final List<Map<String, dynamic>>
      _items = [
    {
      'title': 'Upload Report',
      'icon': Icons.upload_file_rounded,
    },
    {
      'title': 'AI Chat',
      'icon': Icons.smart_toy_rounded,
    },
    {
      'title': 'Scan Medicine',
      'icon': Icons.qr_code_scanner_rounded,
    },
    {
      'title': 'Book Appointment',
      'icon': Icons.calendar_month_rounded,
    },
    {
      'title': 'Water Tracker',
      'icon': Icons.water_drop_rounded,
    },
    {
      'title': 'Yoga Session',
      'icon': Icons.self_improvement_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: _items.length,
      physics:
          const NeverScrollableScrollPhysics(),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (context, index) {
        final item = _items[index];

        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.55),
            borderRadius:
                BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient:
                      AppGradients.primaryGradient,
                ),
                child: Icon(
                  item['icon'],
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(height: 16),

              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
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