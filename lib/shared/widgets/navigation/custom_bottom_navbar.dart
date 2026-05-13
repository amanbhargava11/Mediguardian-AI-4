import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/gradients.dart';
import '../../../core/theme/text_styles.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static final List<Map<String, dynamic>>
      _items = [
    {
      'icon': Icons.home_rounded,
      'label': 'Home',
    },
    {
      'icon': Icons.smart_toy_rounded,
      'label': 'AI Chat',
    },
    {
      'icon': Icons.document_scanner_rounded,
      'label': 'Scanner',
    },
    {
      'icon': Icons.description_rounded,
      'label': 'Reports',
    },
    {
      'icon': Icons.person_rounded,
      'label': 'Profile',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(18),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.white.withOpacity(0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(
              0.08,
            ),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceAround,
        children: List.generate(
          _items.length,
          (index) {
            final item = _items[index];
            final selected =
                currentIndex == index;

            return GestureDetector(
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration:
                    const Duration(milliseconds: 300),
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: selected
                      ? AppGradients
                          .primaryGradient
                      : null,
                  borderRadius:
                      BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    Icon(
                      item['icon'],
                      color: selected
                          ? Colors.white
                          : AppColors
                              .navInactive,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      item['label'],
                      style: AppTextStyles
                          .bodySmall
                          .copyWith(
                        color: selected
                            ? Colors.white
                            : AppColors
                                .navInactive,
                      ),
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