import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/bindings/initial_binding.dart';
import '../core/theme/app_theme.dart';
import 'app_pages.dart';
import 'app_routes.dart';

class MediGuardianApp
    extends StatelessWidget {

  final bool isLoggedIn;

  const MediGuardianApp({
    super.key,
    required this.isLoggedIn,
  });

  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(
      debugShowCheckedModeBanner:
          false,

      title: 'MediGuardian AI',

      initialBinding:
          InitialBinding(),

      initialRoute:
          isLoggedIn
              ? AppRoutes.home
              : AppRoutes.login,

      getPages: AppPages.pages,

      theme: AppTheme.lightTheme,

      darkTheme:
          AppTheme.darkTheme,

      themeMode: ThemeMode.system,
    );
  }
}