import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class VoiceWaveWidget extends StatefulWidget {
  const VoiceWaveWidget({super.key});

  @override
  State<VoiceWaveWidget> createState() => _VoiceWaveWidgetState();
}

class _VoiceWaveWidgetState extends State<VoiceWaveWidget>
    with TickerProviderStateMixin {
  late AnimationController _waveController;
  late AnimationController _rotateController;
  late AnimationController _glowController;
  late AnimationController _depthController;

  late List<Animation<double>> _barAnimations;
  late Animation<double> _rotationAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _depthAnimation;

  @override
  void initState() {
    super.initState();

    // Wave animation
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    // Rotation animation for 3D effect
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    // Glow pulse animation
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    // Depth animation
    _depthController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    // Create staggered animations for each bar
    _barAnimations = List.generate(5, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _waveController,
          curve: Interval(
            index * 0.1,
            1.0,
            curve: Curves.easeInOut,
          ),
        ),
      );
    });

    _rotationAnimation = Tween<double>(begin: -0.15, end: 0.15).animate(
      CurvedAnimation(
        parent: _rotateController,
        curve: Curves.easeInOut,
      ),
    );

    _glowAnimation = Tween<double>(begin: 0.4, end: 0.8).animate(
      CurvedAnimation(
        parent: _glowController,
        curve: Curves.easeInOut,
      ),
    );

    _depthAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _depthController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    _rotateController.dispose();
    _glowController.dispose();
    _depthController.dispose();
    super.dispose();
  }

  Widget _bar(double baseHeight, int index, double delay) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _barAnimations[index],
        _rotateController,
        _glowController,
        _depthController,
      ]),
      builder: (context, child) {
        final animatedHeight =
            baseHeight + (_barAnimations[index].value * 18);
        final rotation = _rotationAnimation.value;
        final glow = _glowAnimation.value;
        final depth = _depthAnimation.value;

        // Calculate 3D position offset based on index
        final zOffset = math.sin(index * 0.5 + _depthController.value * math.pi);
        final scale = 0.9 + (zOffset * 0.1);

        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.002) // perspective
            ..rotateY(rotation + (index - 2) * 0.05)
            ..rotateX(math.sin(_waveController.value * math.pi) * 0.1)
            ..scale(scale * depth)
            ..translate(0.0, 0.0, zOffset * 10),
          alignment: Alignment.center,
          child: Container(
            width: 6,
            height: animatedHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primary.withOpacity(0.6),
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.8),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                // Main glow
                BoxShadow(
                  color: AppColors.primary.withOpacity(glow * 0.6),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
                // Inner glow
                BoxShadow(
                  color: AppColors.primary.withOpacity(glow * 0.3),
                  blurRadius: 20,
                  spreadRadius: 4,
                ),
                // Depth shadow
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: Offset(
                    math.sin(rotation) * 3,
                    4,
                  ),
                ),
              ],
            ),
            // Shimmer effect
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.3 * _waveController.value),
                    Colors.transparent,
                    Colors.white.withOpacity(0.1 * _waveController.value),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotateController,
      builder: (context, child) {
        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(_rotationAnimation.value * 0.3)
            ..translate(
              0.0,
              math.sin(_depthController.value * math.pi) * 3,
              0.0,
            ),
          alignment: Alignment.center,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(0.05),
                  AppColors.primary.withOpacity(0.1),
                  AppColors.primary.withOpacity(0.05),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                _bar(22, 0, 0.0),
                const SizedBox(width: 6),
                _bar(42, 1, 0.1),
                const SizedBox(width: 6),
                _bar(28, 2, 0.2),
                const SizedBox(width: 6),
                _bar(52, 3, 0.3),
                const SizedBox(width: 6),
                _bar(34, 4, 0.4),
              ],
            ),
          ),
        );
      },
    );
  }
}