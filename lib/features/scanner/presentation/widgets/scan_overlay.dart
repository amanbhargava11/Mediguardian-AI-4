import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ScanOverlay extends StatefulWidget {
  const ScanOverlay({super.key});

  @override
  State<ScanOverlay> createState() =>
      _ScanOverlayState();
}

class _ScanOverlayState extends State<ScanOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(30),
                border: Border.all(
                  color: AppColors.primary,
                  width: 3,
                ),
              ),
            ),

            Positioned(
              top: _controller.value * 240,
              child: Container(
                width: 260,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius:
                      BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary
                          .withOpacity(0.6),
                      blurRadius: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}