import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/telemedicine_controller.dart';

class DoctorAvailabilityWidget
    extends StatelessWidget {
  const DoctorAvailabilityWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<TelemedicineController>();

    return Obx(
      () => Wrap(
        spacing: 12,
        runSpacing: 12,
        children:
            controller.slots.map((slot) {
          final selected =
              controller.selectedTime.value ==
                  slot;

          return GestureDetector(
            onTap: () {
              controller.selectTime(slot);
            },
            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primary
                    : Colors.white
                        .withOpacity(0.5),
                borderRadius:
                    BorderRadius.circular(18),
              ),
              child: Text(
                slot,
                style:
                    AppTextStyles.bodyMedium
                        .copyWith(
                  color: selected
                      ? Colors.white
                      : AppColors.textPrimary,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}