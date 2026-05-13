import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/telemedicine_controller.dart';
import '../widgets/doctor_card.dart';
import 'doctor_details_screen.dart';

class DoctorsListScreen
    extends StatelessWidget {
  const DoctorsListScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(
      TelemedicineController(),
    );

    final filters = [
      'All',
      'Cardio',
      'Skin',
      'Neuro',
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
                Text(
                  'Find Doctors',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 28),

                TextField(
                  decoration: InputDecoration(
                    hintText:
                        'Search doctors...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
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

                const SizedBox(height: 24),

                SizedBox(
                  height: 46,
                  child: ListView.builder(
                    scrollDirection:
                        Axis.horizontal,
                    itemCount:
                        filters.length,
                    itemBuilder:
                        (context, index) {
                      final filter =
                          filters[index];

                      return GestureDetector(
                        onTap: () {
                          controller
                              .selectSpecialization(
                            filter,
                          );
                        },
                        child: Obx(
                          () {
                            final selected =
                                controller
                                        .selectedSpecialization
                                        .value ==
                                    filter;

                            return Container(
                              margin:
                                  const EdgeInsets.only(
                                right: 12,
                              ),
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal:
                                    18,
                                vertical:
                                    10,
                              ),
                              decoration:
                                  BoxDecoration(
                                color: selected
                                    ? AppColors
                                        .primary
                                    : Colors
                                        .white
                                        .withOpacity(
                                        0.55,
                                      ),
                                borderRadius:
                                    BorderRadius.circular(
                                  20,
                                ),
                              ),
                              child: Text(
                                filter,
                                style:
                                    AppTextStyles
                                        .bodyMedium
                                        .copyWith(
                                  color: selected
                                      ? Colors
                                          .white
                                      : AppColors
                                          .textPrimary,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 28),

                Expanded(
                  child: Obx(
                    () => ListView.builder(
                      itemCount:
                          controller
                              .doctors.length,
                      itemBuilder:
                          (context, index) {
                        final doctor =
                            controller
                                .doctors[index];

                        return DoctorCard(
                          name:
                              doctor['name'],
                          specialization:
                              doctor[
                                  'specialization'],
                          experience:
                              doctor[
                                  'experience'],
                          rating:
                              doctor['rating'],
                          online:
                              doctor['online'],
                          onTap: () {
                            Get.to(
                              () =>
                                  const DoctorDetailsScreen(),
                            );
                          },
                        );
                      },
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