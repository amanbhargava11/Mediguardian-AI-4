import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/bindings/initial_binding.dart';
import '../core/theme/app_theme.dart';
import 'app_pages.dart';
import 'app_routes.dart';

class MediGuardianApp
    extends StatelessWidget {
  const MediGuardianApp({
    super.key,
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
          AppRoutes.splash,

      getPages: AppPages.pages,

      theme: AppTheme.lightTheme,

      darkTheme:
          AppTheme.darkTheme,

      themeMode: ThemeMode.system,
    );
  }
}
