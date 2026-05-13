import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class BreathingIndicator
    extends StatefulWidget {
  const BreathingIndicator({
    super.key,
  });

  @override
  State<BreathingIndicator> createState() =>
      _BreathingIndicatorState();
}

class _BreathingIndicatorState
    extends State<BreathingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration:
          const Duration(seconds: 3),
    )..repeat(reverse: true);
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
        final scale =
            1 + (_controller.value * 0.2);

        return Transform.scale(
          scale: scale,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary
                  .withOpacity(0.18),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary
                      .withOpacity(0.3),
                  blurRadius: 30,
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'Breathe',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}