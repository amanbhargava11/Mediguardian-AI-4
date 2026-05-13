import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class VoiceWaveWidget extends StatefulWidget {
  const VoiceWaveWidget({super.key});

  @override
  State<VoiceWaveWidget> createState() =>
      _VoiceWaveWidgetState();
}

class _VoiceWaveWidgetState
    extends State<VoiceWaveWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _bar(double height) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Container(
          width: 6,
          height:
              height + (_controller.value * 18),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius:
                BorderRadius.circular(30),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.center,
      children: [
        _bar(22),
        const SizedBox(width: 6),
        _bar(42),
        const SizedBox(width: 6),
        _bar(28),
        const SizedBox(width: 6),
        _bar(52),
        const SizedBox(width: 6),
        _bar(34),
      ],
    );
  }
}