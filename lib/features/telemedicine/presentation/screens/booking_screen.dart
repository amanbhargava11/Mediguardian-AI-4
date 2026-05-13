import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import 'video_call_screen.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({
    super.key,
  });

  Widget consultationTile(
    String title,
  ) {
    return GlassCard(
      child: Row(
        children: [
          const Icon(
            Icons.video_call_rounded,
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,
              style:
                  AppTextStyles.titleMedium,
            ),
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
                        'Book Appointment',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                consultationTile(
                  'Video Consultation',
                ),

                const SizedBox(height: 18),

                consultationTile(
                  'Voice Consultation',
                ),

                const SizedBox(height: 30),

                TextField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText:
                        'Patient notes...',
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

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'Payment Summary',
                        style:
                            AppTextStyles
                                .titleLarge,
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Text(
                        'Consultation Fee: \$45',
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        'Platform Fee: \$5',
                        style:
                            AppTextStyles
                                .bodyLarge,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      Text(
                        'Total: \$50',
                        style:
                            AppTextStyles
                                .headlineMedium,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 34),

                PrimaryButton(
                  text: 'Confirm Booking',
                  icon: Icons.check_circle,
                  onPressed: () {
                    Get.to(
                      () =>
                          const VideoCallScreen(),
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