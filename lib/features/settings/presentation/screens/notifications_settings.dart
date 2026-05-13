import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/settings_controller.dart';

class NotificationsSettingsScreen
    extends StatelessWidget {
  const NotificationsSettingsScreen({
    super.key,
  });

  Widget switchTile(
    String title,
    RxBool value,
    Function(bool) onChanged,
  ) {
    return GlassCard(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: Text(
                title,
                style:
                    AppTextStyles.titleMedium,
              ),
            ),

            Switch(
              value: value.value,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<SettingsController>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients
              .softBackgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const BackButton(),

                    Expanded(
                      child: Text(
                        'Notification Settings',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                switchTile(
                  'Medication Reminders',
                  controller
                      .medicationReminder,
                  controller
                      .toggleMedication,
                ),

                switchTile(
                  'Water Intake Alerts',
                  controller.waterReminder,
                  controller.toggleWater,
                ),

                switchTile(
                  'Appointment Alerts',
                  controller
                      .appointmentAlerts,
                  controller
                      .toggleAppointment,
                ),

                switchTile(
                  'AI Health Insights',
                  controller.aiInsights,
                  controller.toggleAI,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}