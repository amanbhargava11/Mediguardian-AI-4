import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../controller/scanner_controller.dart';

class ScannerActionButtons
    extends StatelessWidget {
  const ScannerActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScannerController>();

    Widget actionButton({
      required IconData icon,
      required VoidCallback onTap,
    }) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.55),
            border: Border.all(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceEvenly,
      children: [
        actionButton(
          icon: Icons.flash_on_rounded,
          onTap: controller.toggleFlash,
        ),

        GestureDetector(
          onTap: controller.startScan,
          child: Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary
                      .withOpacity(0.45),
                  blurRadius: 24,
                ),
              ],
            ),
            child: const Icon(
              Icons.document_scanner_rounded,
              color: Colors.white,
              size: 36,
            ),
          ),
        ),

        actionButton(
          icon: Icons.flip_camera_ios_rounded,
          onTap: controller.switchCamera,
        ),
      ],
    );
  }
}