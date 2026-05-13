import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/notifications_controller.dart';
import '../widgets/notification_tile.dart';

class NotificationsScreen
    extends StatelessWidget {
  const NotificationsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(
      NotificationsController(),
    );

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
                  'Notifications',
                  style:
                      AppTextStyles
                          .headlineMedium,
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: Obx(
                    () => ListView.builder(
                      itemCount:
                          controller
                              .notifications
                              .length,
                      itemBuilder:
                          (context, index) {
                        final notification =
                            controller
                                    .notifications[
                                index];

                        return Dismissible(
                          key: ValueKey(
                            notification[
                                'title'],
                          ),
                          background:
                              Container(
                            alignment:
                                Alignment
                                    .centerRight,
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  24,
                            ),
                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(
                                28,
                              ),
                              color:
                                  Colors.red,
                            ),
                            child: const Icon(
                              Icons.delete,
                              color:
                                  Colors.white,
                            ),
                          ),
                          child:
                              NotificationTile(
                            title:
                                notification[
                                    'title'],
                            subtitle:
                                notification[
                                    'subtitle'],
                            time:
                                notification[
                                    'time'],
                            read:
                                notification[
                                    'read'],
                            onTap: () {
                              controller
                                  .markAsRead(
                                index,
                              );
                            },
                          ),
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