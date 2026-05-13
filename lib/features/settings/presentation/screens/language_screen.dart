import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/settings_controller.dart';

class LanguageScreen
    extends StatelessWidget {
  const LanguageScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<SettingsController>();

    final languages = [
      'English',
      'Hindi',
      'Spanish',
      'French',
      'German',
    ];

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
                        'Language',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                TextField(
                  decoration: InputDecoration(
                    hintText:
                        'Search language...',
                    prefixIcon: const Icon(
                      Icons.search,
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

                const SizedBox(height: 30),

                Expanded(
                  child: ListView.builder(
                    itemCount:
                        languages.length,
                    itemBuilder:
                        (context, index) {
                      final language =
                          languages[index];

                      return Obx(
                        () {
                          final selected =
                              controller
                                      .selectedLanguage
                                      .value ==
                                  language;

                          return GlassCard(
                            margin:
                                const EdgeInsets.only(
                              bottom: 18,
                            ),
                            onTap: () {
                              controller
                                  .changeLanguage(
                                language,
                              );
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    language,
                                    style:
                                        AppTextStyles
                                            .titleMedium,
                                  ),
                                ),

                                if (selected)
                                  const Icon(
                                    Icons
                                        .check_circle,
                                    color: AppColors
                                        .primary,
                                  ),
                              ],
                            ),
                          );
                        },
                      );
                    },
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