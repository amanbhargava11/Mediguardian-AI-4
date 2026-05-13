// Loading Widget Widget
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class LoadingWidget extends StatefulWidget {
  final double size;

  const LoadingWidget({
    super.key,
    this.size = 48,
  });

  @override
  State<LoadingWidget> createState() => _LoadingWidgetState();
}

class _LoadingWidgetState extends State<LoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.primary.withOpacity(0.15),
            width: 5,
          ),
        ),
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            border: Border(
              top: BorderSide(
                color: AppColors.primary,
                width: 4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}