import 'package:flutter/material.dart';

import '../../../../core/theme/text_styles.dart';

class AbnormalValueTile extends StatefulWidget {
  final String title;
  final String value;
  final String risk;

  const AbnormalValueTile({
    super.key,
    required this.title,
    required this.value,
    required this.risk,
  });

  @override
  State<AbnormalValueTile> createState() => _AbnormalValueTileState();
}

class _AbnormalValueTileState extends State<AbnormalValueTile> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isHigh = widget.risk == 'High';
    final riskColor = isHigh ? Colors.red : Colors.orange;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isHigh
                ? Colors.red.withOpacity(0.08)
                : Colors.orange.withOpacity(0.08),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: riskColor,
                size: 24,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: AppTextStyles.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.value,
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              Text(
                widget.risk,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: riskColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}