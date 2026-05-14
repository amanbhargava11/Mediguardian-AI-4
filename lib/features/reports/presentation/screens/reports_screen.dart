import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../controller/reports_controller.dart';
import '../widgets/report_card.dart';
import '../widgets/report_statistics_section.dart';
import 'report_summary_screen.dart';
import 'upload_report_screen.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen>
    with TickerProviderStateMixin {
  late ReportsController controller;
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  final List<String> filters = [
    'All',
    'Blood',
    'Heart',
    'Diabetes',
  ];

  @override
  void initState() {
    super.initState();
    controller = Get.put(ReportsController());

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
                    Expanded(
                      child: Text(
                        'Medical Reports',
                        style: AppTextStyles.headlineMedium,
                      ),
                    ),
                    _pressEffect(
                      onTap: () {
                        Get.to(() => const UploadReportScreen());
                      },
                      child: AnimatedBuilder(
                        animation: _floatAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _floatAnimation.value),
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.55),
                              ),
                              child: const Icon(
                                Icons.upload_file_rounded,
                                color: AppColors.primary,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// Statistics Section
                const ReportStatisticsSection(),

                const SizedBox(height: 30),

                /// Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search reports...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.55),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: AppColors.primary.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// Filter Chips
                SizedBox(
                  height: 46,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: filters.length,
                    itemBuilder: (context, index) {
                      final filter = filters[index];
                      return Obx(
                        () {
                          final selected =
                              controller.selectedFilter.value == filter;

                          return _pressEffect(
                            onTap: () {
                              controller.updateFilter(filter);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.primary
                                    : Colors.white.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Center(
                                child: Text(
                                  filter,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: selected
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                    fontWeight: selected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                /// Report List
                Obx(
                  () => ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.reports.length,
                    itemBuilder: (context, index) {
                      final report = controller.reports[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: ReportCard(
                          title: report['title'],
                          date: report['date'],
                          type: report['type'],
                          status: report['status'],
                          onTap: () {
                            Get.to(() => const ReportSummaryScreen());
                          },
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                /// Upload Button
                _pressEffect(
                  onTap: () {
                    Get.to(() => const UploadReportScreen());
                  },
                  child: PrimaryButton(
                    text: 'Upload New Report',
                    icon: Icons.upload_rounded,
                    onPressed: () {
                      Get.to(() => const UploadReportScreen());
                    },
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