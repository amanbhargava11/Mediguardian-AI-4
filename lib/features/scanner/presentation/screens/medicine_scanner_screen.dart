import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/scanner_controller.dart';
import '../widgets/scan_overlay.dart';
import '../widgets/scanner_action_buttons.dart';

class MedicineScannerScreen
    extends StatelessWidget {
  const MedicineScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ScannerController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  margin:
                      const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                      36,
                    ),
                    gradient:
                        LinearGradient(
                      colors: [
                        Colors.black
                            .withOpacity(0.85),
                        Colors.black
                            .withOpacity(0.65),
                      ],
                    ),
                  ),
                ),
              ),

              Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.all(
                      22,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: Get.back,
                          icon: const Icon(
                            Icons
                                .arrow_back_ios_new_rounded,
                            color: Colors.white,
                          ),
                        ),

                        Expanded(
                          child: Text(
                            'AI Medicine Scanner',
                            style:
                                AppTextStyles
                                    .titleLarge
                                    .copyWith(
                              color:
                                  Colors.white,
                            ),
                          ),
                        ),

                        Container(
                          width: 48,
                          height: 48,
                          decoration:
                              BoxDecoration(
                            shape:
                                BoxShape.circle,
                            color: Colors
                                .white
                                .withOpacity(
                              0.12,
                            ),
                          ),
                          child: const Icon(
                            Icons
                                .photo_library_rounded,
                            color:
                                Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  const ScanOverlay(),

                  const SizedBox(height: 40),

                  Text(
                    'Align medicine inside frame',
                    style: AppTextStyles
                        .bodyLarge
                        .copyWith(
                      color: Colors.white,
                    ),
                  ),

                  const Spacer(),

                  const ScannerActionButtons(),

                  const SizedBox(height: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}