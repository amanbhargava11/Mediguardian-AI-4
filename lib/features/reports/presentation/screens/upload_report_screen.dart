import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/reports_controller.dart';

class UploadReportScreen
    extends StatelessWidget {
  const UploadReportScreen({
    super.key,
  });

  Widget uploadOption(
    IconData icon,
    String title,
  ) {
    return Expanded(
      child: GlassCard(
        child: Column(
          children: [
            Icon(
              icon,
              size: 34,
              color: AppColors.primary,
            ),

            const SizedBox(height: 16),

            Text(
              title,
              textAlign: TextAlign.center,
              style:
                  AppTextStyles.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<ReportsController>();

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
                    IconButton(
                      onPressed: Get.back,
                      icon: const Icon(
                        Icons
                            .arrow_back_ios_new_rounded,
                      ),
                    ),

                    Expanded(
                      child: Text(
                        'Upload Report',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 34),

                GlassCard(
                  child: Column(
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration:
                            BoxDecoration(
                          shape:
                              BoxShape.circle,
                          color: AppColors
                              .primary
                              .withOpacity(
                            0.12,
                          ),
                        ),
                        child: const Icon(
                          Icons.cloud_upload,
                          size: 42,
                          color:
                              AppColors.primary,
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      Text(
                        'Drag & Drop Report',
                        style:
                            AppTextStyles
                                .titleLarge,
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Text(
                        'Upload medical reports in PDF or image format.',
                        textAlign:
                            TextAlign.center,
                        style:
                            AppTextStyles
                                .bodyMedium,
                      ),

                      const SizedBox(
                        height: 28,
                      ),

                      Obx(
                        () => LinearProgressIndicator(
                          value: controller
                              .uploadProgress
                              .value,
                          color:
                              AppColors.primary,
                          backgroundColor:
                              AppColors.border,
                          minHeight: 10,
                          borderRadius:
                              BorderRadius.circular(
                            22,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Obx(
                        () => Text(
                          '${(controller.uploadProgress.value * 100).toInt()}% Uploaded',
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    uploadOption(
                      Icons.image_rounded,
                      'Gallery',
                    ),

                    const SizedBox(width: 18),

                    uploadOption(
                      Icons.picture_as_pdf,
                      'Upload PDF',
                    ),

                    const SizedBox(width: 18),

                    uploadOption(
                      Icons.camera_alt_rounded,
                      'Camera Scan',
                    ),
                  ],
                ),

                const SizedBox(height: 34),

                PrimaryButton(
                  text: 'Analyze Report',
                  icon:
                      Icons.analytics_rounded,
                  onPressed: () {
                    Get.toNamed(
                      '/report-summary',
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