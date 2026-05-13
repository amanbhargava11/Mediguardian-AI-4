import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/medication_controller.dart';
import '../widgets/medicine_timeline.dart';
import 'adherence_screen.dart';
import 'medicine_verification_screen.dart';

class MedicationScheduleScreen
    extends StatelessWidget {
  const MedicationScheduleScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(MedicationController());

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
                        'Medication Schedule',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get.to(
                          () =>
                              const AdherenceScreen(),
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
                          Icons.analytics,
                          color:
                              AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                GlassCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.notifications_active,
                        color:
                            AppColors.primary,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'Smart medication reminders enabled.',
                          style:
                              AppTextStyles
                                  .bodyLarge,
                        ),
                      ),

                      Obx(
                        () => Switch(
                          value: controller
                              .reminderEnabled
                              .value,
                          activeThumbColor:
                              AppColors.primary,
                          onChanged: controller
                              .toggleReminder,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const MedicineTimeline(
                  period: 'Morning',
                ),

                const SizedBox(height: 30),

                const MedicineTimeline(
                  period: 'Afternoon',
                ),

                const SizedBox(height: 30),

                const MedicineTimeline(
                  period: 'Night',
                ),

                const SizedBox(height: 30),

                GlassCard(
                  onTap: () {
                    Get.to(
                      () =>
                          const MedicineVerificationScreen(),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(
                        Icons.qr_code_scanner,
                        color:
                            AppColors.primary,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'Verify Medicine with AI Scanner',
                          style:
                              AppTextStyles
                                  .titleMedium,
                        ),
                      ),

                      const Icon(
                        Icons
                            .arrow_forward_ios_rounded,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}