import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../widgets/doctor_availability_widget.dart';
import 'booking_screen.dart';

class DoctorDetailsScreen
    extends StatelessWidget {
  const DoctorDetailsScreen({
    super.key,
  });

  Widget infoTile(
    String title,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
                AppTextStyles.bodyMedium,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style:
                AppTextStyles.titleMedium,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                    const BackButton(),

                    Expanded(
                      child: Text(
                        'Doctor Details',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration:
                            BoxDecoration(
                          shape:
                              BoxShape.circle,
                          color: AppColors
                              .primary
                              .withOpacity(
                            0.12,
                          ),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 54,
                          color:
                              AppColors.primary,
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Text(
                        'Dr. Sarah Johnson',
                        style:
                            AppTextStyles
                                .headlineMedium,
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        'Cardiologist',
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,
                        children: [
                          const Icon(
                            Icons.star,
                            color:
                                Colors.amber,
                          ),

                          const SizedBox(
                            width: 6,
                          ),

                          Text(
                            '4.9 Rating',
                            style:
                                AppTextStyles
                                    .titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      infoTile(
                        'Qualifications',
                        'MBBS, MD Cardiology',
                      ),

                      infoTile(
                        'Experience',
                        '8 Years',
                      ),

                      infoTile(
                        'Consultation Fee',
                        '\$45',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  'Available Slots',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 18),

                const DoctorAvailabilityWidget(),

                const SizedBox(height: 30),

                GlassCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons
                            .auto_awesome_rounded,
                        color:
                            AppColors.primary,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'AI recommends this doctor based on your health history.',
                          style:
                              AppTextStyles
                                  .bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 34),

                PrimaryButton(
                  text: 'Book Appointment',
                  icon:
                      Icons.calendar_today,
                  onPressed: () {
                    Get.to(
                      () =>
                          const BookingScreen(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}