import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/reports_controller.dart';
import '../widgets/abnormal_value_tile.dart';

class ReportSummaryScreen extends StatefulWidget {
  const ReportSummaryScreen({super.key});

  @override
  State<ReportSummaryScreen> createState() => _ReportSummaryScreenState();
}

class _ReportSummaryScreenState extends State<ReportSummaryScreen>
    with TickerProviderStateMixin {
  late ReportsController controller;
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    controller = Get.find<ReportsController>();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _floatAnimation = Tween<double>(begin: -3, end: 3).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );

    _floatController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  Widget _pressEffect({required Widget child, VoidCallback? onTap}) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool pressed = false;
        return GestureDetector(
          onTapDown: (_) => setState(() => pressed = true),
          onTapUp: (_) => setState(() => pressed = false),
          onTapCancel: () => setState(() => pressed = false),
          onTap: onTap,
          child: AnimatedScale(
            scale: pressed ? 0.96 : 1,
            duration: const Duration(milliseconds: 120),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  children: [
                    _pressEffect(
                      onTap: Get.back,
                      child: IconButton(
                        onPressed: Get.back,
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'AI Report Summary',
                        style: AppTextStyles.headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// Health Score Card
                GlassCard(
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _floatAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _floatAnimation.value),
                            child: const SizedBox(
                              width: 170,
                              height: 170,
                              child: CircularProgressIndicator(
                                value: 0.84,
                                strokeWidth: 14,
                                backgroundColor: AppColors.border,
                                color: AppColors.primary,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '84 Health Score',
                        style: AppTextStyles.headlineMedium,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Overall health condition is stable with minor abnormalities detected.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// Abnormal Values Title
                Text(
                  'Abnormal Values',
                  style: AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 20),

                /// Abnormal Value Tiles
                Obx(
                  () => Column(
                    children: controller.abnormalValues
                        .map(
                          (item) => AbnormalValueTile(
                            title: item['title'],
                            value: item['value'],
                            risk: item['risk'],
                          ),
                        )
                        .toList(),
                  ),
                ),

                const SizedBox(height: 28),

                /// AI Recommendations Card
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.recommend_rounded,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'AI Recommendations',
                            style: AppTextStyles.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        '• Increase Vitamin D intake.\n\n• Reduce sugar consumption.\n\n• Maintain hydration and regular exercise.\n\n• Follow up with doctor if symptoms persist.',
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                /// Simplified Explanation Card
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Simplified Explanation',
                        style: AppTextStyles.titleLarge,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Your blood sugar levels are slightly above normal and Vitamin D levels are lower than recommended. Overall health condition is manageable with lifestyle improvements.',
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}