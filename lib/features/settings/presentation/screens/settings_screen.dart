import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/settings_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/settings_tile.dart';
import 'language_screen.dart';
import 'notifications_settings.dart';
import 'privacy_screen.dart';

class SettingsScreen
    extends StatelessWidget {
  const SettingsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(SettingsController());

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
              children: [
                const ProfileHeader(),

                const SizedBox(height: 34),

                SettingsTile(
                  title: 'Privacy Settings',
                  icon: Icons.lock_outline,
                  onTap: () {
                    Get.to(
                      () =>
                          const PrivacyScreen(),
                    );
                  },
                ),

                SettingsTile(
                  title:
                      'Notification Settings',
                  icon:
                      Icons.notifications,
                  onTap: () {
                    Get.to(
                      () =>
                          const NotificationsSettingsScreen(),
                    );
                  },
                ),

                SettingsTile(
                  title: 'Language',
                  icon: Icons.language,
                  onTap: () {
                    Get.to(
                      () =>
                          const LanguageScreen(),
                    );
                  },
                ),

                SettingsTile(
                  title: 'Account Security',
                  icon: Icons.security,
                  onTap: () {},
                ),

                SettingsTile(
                  title: 'About App',
                  icon: Icons.info_outline,
                  onTap: () {},
                ),

                SettingsTile(
                  title: 'Logout',
                  icon: Icons.logout,
                  onTap: () {},
                ),

                const SizedBox(height: 30),

                Text(
                  'MediGuardian AI v1.0',
                  style:
                      AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}