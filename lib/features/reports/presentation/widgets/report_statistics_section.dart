import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class ReportStatisticsSection extends StatefulWidget {
  const ReportStatisticsSection({super.key});

  @override
  State<ReportStatisticsSection> createState() => _ReportStatisticsSectionState();
}

class _ReportStatisticsSectionState extends State<ReportStatisticsSection>
    with TickerProviderStateMixin {
  late List<AnimationController> _floatControllers;
  late List<Animation<double>> _floatAnimations;
  late List<bool> _isPressed;

  final List<Map<String, dynamic>> _stats = [
    {
      'title': 'Reports',
      'value': '24',
      'icon': Icons.description_rounded,
    },
    {
      'title': 'AI Accuracy',
      'value': '96%',
      'icon': Icons.analytics_rounded,
    },
    {
      'title': 'Alerts',
      'value': '3',
      'icon': Icons.warning_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();
    _floatControllers = [];
    _floatAnimations = [];
    _isPressed = List.filled(3, false);

    for (int i = 0; i < 3; i++) {
      final controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 2200 + (i * 200)),
      );

      final animation = Tween<double>(begin: -3, end: 3).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.easeInOut,
        ),
      );

      controller.repeat(reverse: true);
      _floatControllers.add(controller);
      _floatAnimations.add(animation);
    }
  }

  @override
  void dispose() {
    for (final controller in _floatControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget statCard(
    String title,
    String value,
    IconData icon,
    int index,
  ) {
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed[index] = true),
        onTapUp: (_) => setState(() => _isPressed[index] = false),
        onTapCancel: () => setState(() => _isPressed[index] = false),
        child: AnimatedBuilder(
          animation: _floatAnimations[index],
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _floatAnimations[index].value),
              child: AnimatedScale(
                scale: _isPressed[index] ? 0.96 : 1,
                duration: const Duration(milliseconds: 120),
                child: GlassCard(
                  child: Column(
                    children: [
                      Icon(
                        icon,
                        color: AppColors.primary,
                        size: 34,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        value,
                        style: AppTextStyles.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        statCard('Reports', '24', Icons.description_rounded, 0),
        const SizedBox(width: 18),
        statCard('AI Accuracy', '96%', Icons.analytics_rounded, 1),
        const SizedBox(width: 18),
        statCard('Alerts', '3', Icons.warning_rounded, 2),
      ],
    );
  }
}