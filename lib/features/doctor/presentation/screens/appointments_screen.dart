import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/doctor_controller.dart';
import '../widgets/appointment_tile.dart';
import 'consultation_screen.dart';

class AppointmentsScreen
    extends StatelessWidget {
  const AppointmentsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<DoctorController>();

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
                        'Appointments',
                        style: AppTextStyles
                            .headlineMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                Expanded(
                  child: Obx(
                    () => ListView.builder(
                      itemCount:
                          controller
                              .appointments
                              .length,
                      itemBuilder:
                          (context, index) {
                        final appointment =
                            controller
                                    .appointments[
                                index];

                        return AppointmentTile(
                          patient:
                              appointment[
                                  'patient'],
                          time:
                              appointment[
                                  'time'],
                          status:
                              appointment[
                                  'status'],
                          onTap: () {
                            Get.to(
                              () =>
                                  const ConsultationScreen(),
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