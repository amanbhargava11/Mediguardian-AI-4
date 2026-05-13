import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/yoga_controller.dart';
import '../widgets/yoga_pose_card.dart';

class YogaPlanScreen
    extends StatelessWidget {
  const YogaPlanScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<YogaController>();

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
                        'Yoga Plans',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: Obx(
                    () => ListView(
                      children:
                          controller
                              .yogaPlans
                              .map(
                                (plan) =>
                                    YogaPoseCard(
                                  title: plan['title'] ?? '',

                                  duration: plan['duration'] ?? '',
                                  
                                  level: plan['level'] ?? '',
                                ),
                              )
                              .toList(),
                    ),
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
