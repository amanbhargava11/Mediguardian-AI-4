import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/reports_controller.dart';

class UploadReportScreen extends StatefulWidget {
  const UploadReportScreen({super.key});

  @override
  State<UploadReportScreen> createState() => _UploadReportScreenState();
}

class _UploadReportScreenState extends State<UploadReportScreen>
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

    _floatAnimation = Tween<double>(begin: -4, end: 4).animate(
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

  Widget uploadOption(IconData icon, String title) {
    return Expanded(
      child: _pressEffect(
        onTap: () {},
        child: GlassCard(
          child: SizedBox(
            height: 110,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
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
                        'Upload Report',
                        style: AppTextStyles.headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 34),

                /// Upload Card
                GlassCard(
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _floatAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _floatAnimation.value),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary.withOpacity(0.12),
                              ),
                              child: const Icon(
                                Icons.cloud_upload_rounded,
                                size: 42,
                                color: AppColors.primary,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Drag & Drop Report',
                        style: AppTextStyles.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Upload medical reports in PDF or image format.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium,
                      ),
                      const SizedBox(height: 28),
                      Obx(
                        () => LinearProgressIndicator(
                          value: controller.uploadProgress.value,
                          color: AppColors.primary,
                          backgroundColor: AppColors.border,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Obx(
                        () => Text(
                          '${(controller.uploadProgress.value * 100).toInt()}% Uploaded',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// Upload Options Row
                Row(
                  children: [
                    uploadOption(Icons.image_rounded, 'Gallery'),
                    const SizedBox(width: 18),
                    uploadOption(Icons.picture_as_pdf, 'Upload PDF'),
                    const SizedBox(width: 18),
                    uploadOption(Icons.camera_alt_rounded, 'Camera Scan'),
                  ],
                ),

                const SizedBox(height: 34),

                /// Analyze Button
                _pressEffect(
                  onTap: () {
                    Get.toNamed('/report-summary');
                  },
                  child: PrimaryButton(
                    text: 'Analyze Report',
                    icon: Icons.analytics_rounded,
                    onPressed: () {
                      Get.toNamed('/report-summary');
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