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

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(ReportsController());

    final filters = [
      'All',
      'Blood',
      'Heart',
      'Diabetes',
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients
              .softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Medical Reports',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get.to(
                          () =>
                              const UploadReportScreen(),
                        );
                      },
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration:
                            BoxDecoration(
                          shape:
                              BoxShape.circle,
                          color: Colors.white
                              .withOpacity(
                            0.55,
                          ),
                        ),
                        child: const Icon(
                          Icons
                              .upload_file_rounded,
                          color:
                              AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const ReportStatisticsSection(),

                const SizedBox(height: 30),

                TextField(
                  decoration: InputDecoration(
                    hintText:
                        'Search reports...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                    ),
                    filled: true,
                    fillColor:
                        Colors.white
                            .withOpacity(0.55),
                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                        24,
                      ),
                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  height: 46,
                  child: ListView.builder(
                    scrollDirection:
                        Axis.horizontal,
                    itemCount:
                        filters.length,
                    itemBuilder:
                        (context, index) {
                      final filter =
                          filters[index];

                      return Obx(
                        () {
                          final selected =
                              controller
                                      .selectedFilter
                                      .value ==
                                  filter;

                          return GestureDetector(
                            onTap: () {
                              controller
                                  .updateFilter(
                                filter,
                              );
                            },
                            child: Container(
                              margin:
                                  const EdgeInsets.only(
                                right: 12,
                              ),
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration:
                                  BoxDecoration(
                                color: selected
                                    ? AppColors
                                        .primary
                                    : Colors
                                        .white
                                        .withOpacity(
                                        0.5,
                                      ),
                                borderRadius:
                                    BorderRadius.circular(
                                  22,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  filter,
                                  style:
                                      AppTextStyles
                                          .bodyMedium
                                          .copyWith(
                                    color: selected
                                        ? Colors
                                            .white
                                        : AppColors
                                            .textPrimary,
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

                Obx(
                  () => ListView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount:
                        controller
                            .reports.length,
                    itemBuilder:
                        (context, index) {
                      final report =
                          controller
                              .reports[index];

                      return ReportCard(
                        title:
                            report['title'],
                        date: report['date'],
                        type: report['type'],
                        status:
                            report['status'],
                        onTap: () {
                          Get.to(
                            () =>
                                const ReportSummaryScreen(),
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                PrimaryButton(
                  text: 'Upload New Report',
                  icon:
                      Icons.upload_rounded,
                  onPressed: () {
                    Get.to(
                      () =>
                          const UploadReportScreen(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}