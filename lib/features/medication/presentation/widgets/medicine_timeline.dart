import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/text_styles.dart';
import '../../controller/medication_controller.dart';
import 'medicine_reminder_card.dart';

class MedicineTimeline extends StatelessWidget {
  final String period;

  const MedicineTimeline({
    super.key,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<MedicationController>();

    return Obx(
      () {
        final medicines =
            controller.medicines
                .where(
                  (medicine) =>
                      medicine['period'] ==
                      period,
                )
                .toList();

        return Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              period,
              style:
                  AppTextStyles.headlineMedium,
            ),

            const SizedBox(height: 18),

            ...List.generate(
              medicines.length,
              (index) {
                final medicine =
                    medicines[index];

                return MedicineReminderCard(
                  name: medicine['name'],
                  dosage:
                      medicine['dosage'],
                  time: medicine['time'],
                  taken:
                      medicine['taken'],
                  onTaken: () {
                    final originalIndex =
                        controller
                            .medicines
                            .indexOf(
                      medicine,
                    );

                    controller.markAsTaken(
                      originalIndex,
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}